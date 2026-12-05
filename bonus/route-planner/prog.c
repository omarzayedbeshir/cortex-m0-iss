/* ===== CSCE 2303 bare-metal runtime: leave this block unchanged =====
 * No headers, standard library, libgcc, heap, or operating system.
 * ARM AAPCS passes arguments/results in r0-r3, matching the course SVC ABI.
 * Naked wrappers contain only basic assembly; the SVC preserves other registers.
 */
#define ISS_CALL __attribute__((naked, noinline, unused)) static
ISS_CALL void iss_putchar(int byte)                     { __asm volatile("svc #0x10\n bx lr"); }
ISS_CALL void iss_puts(const char *text)                 { __asm volatile("svc #0x11\n bx lr"); }
ISS_CALL void iss_putint(int value)                     { __asm volatile("svc #0x12\n bx lr"); }
ISS_CALL void iss_puthex(unsigned value)                { __asm volatile("svc #0x13\n bx lr"); }
ISS_CALL int iss_getchar(void)                          { __asm volatile("svc #0x14\n bx lr"); }
ISS_CALL int iss_getint(void)                           { __asm volatile("svc #0x15\n bx lr"); }
ISS_CALL int iss_read(int fd, void *buf, unsigned n)     { __asm volatile("svc #0x22\n bx lr"); }
ISS_CALL int iss_write(int fd, const void *buf, unsigned n) { __asm volatile("svc #0x23\n bx lr"); }
__attribute__((naked, noreturn)) static void iss_exit(int status) {
    __asm volatile("svc #0x00\n1: b 1b");
}
#undef ISS_CALL
extern unsigned char __bss_start__[], __bss_end__[];
int main(void);
__attribute__((noreturn)) void _start(void) {
    /* The dump loader places .data at its RAM address; clear .bss here. */
    for (unsigned char *p = __bss_start__; p < __bss_end__; ++p) *p = 0;
    iss_exit(main());
}
__attribute__((section(".vectors"), used))
static void *const vectors[2] = { (void *)0x20040000, (void *)_start };
/* ===== end of runtime block: write your program below ===== */

enum {
    MAX_WIDTH = 24,
    MAX_HEIGHT = 16,
    MAX_CELLS = MAX_WIDTH * MAX_HEIGHT,
    NO_CELL = -1,
    UNREACHED = 32767
};

enum Result {
    INVALID_MAP,
    NO_ROUTE,
    ROUTE_FOUND
};

struct Scenario {
    const char *name;
    const char *const *rows;
    int height;
    enum Result expected;
    int expected_cost;
    int expected_steps;
};

struct Grid {
    int width;
    int height;
    int start;
    int goal;
    char tile[MAX_CELLS];
};

struct Search {
    short distance[MAX_CELLS];
    short predecessor[MAX_CELLS];
    unsigned char settled[MAX_CELLS];
};

struct Route {
    short cells[MAX_CELLS];
    unsigned char marked[MAX_CELLS];
    int count;
    int cost;
};

static struct Grid grid;
static struct Search search;
static struct Route route;

/* A digit is the cost of entering that tile. Dots and G cost one. */
static const char *const detour[] = {
    "#########",
    "#S99999G#",
    "#.......#",
    "#########"
};

static const char *const corridors[] = {
    "###########",
    "#S..#.....#",
    "###.#.###G#",
    "#...#...#.#",
    "#.#####.#.#",
    "#.........#",
    "###########"
};

static const char *const direct[] = {
    "SG"
};

static const char *const disconnected[] = {
    "#######",
    "#S.#.G#",
    "#..#..#",
    "#######"
};

static const char *const malformed[] = {
    "#####",
    "#S.G#",
    "####"
};

#define ROWS(map) (sizeof(map) / sizeof((map)[0]))

static const struct Scenario scenarios[] = {
    { "Weighted detour", detour, ROWS(detour), ROUTE_FOUND, 8, 8 },
    { "Winding corridors", corridors, ROWS(corridors), ROUTE_FOUND, 19, 19 },
    { "Adjacent endpoints", direct, ROWS(direct), ROUTE_FOUND, 1, 1 },
    { "Disconnected goal", disconnected, ROWS(disconnected), NO_ROUTE, 0, 0 },
    { "Uneven rows", malformed, ROWS(malformed), INVALID_MAP, 0, 0 }
};

static int read_row_width(const char *row)
{
    int width = 0;

    while (width <= MAX_WIDTH && row[width] != '\0') {
        ++width;
    }

    return width;
}

static int enter_cost(char tile)
{
    if (tile >= '1' && tile <= '9') {
        return tile - '0';
    }

    if (tile == '.' || tile == 'S' || tile == 'G') {
        return 1;
    }

    return 0;
}

static int load_grid(const struct Scenario *scenario)
{
    if (scenario->height < 1 || scenario->height > MAX_HEIGHT) {
        return 0;
    }

    grid.height = scenario->height;
    grid.width = read_row_width(scenario->rows[0]);
    if (grid.width < 1 || grid.width > MAX_WIDTH) {
        return 0;
    }

    grid.start = NO_CELL;
    grid.goal = NO_CELL;
    int cell = 0;

    for (int row = 0; row < grid.height; ++row) {
        const char *line = scenario->rows[row];
        if (read_row_width(line) != grid.width) {
            return 0;
        }

        for (int col = 0; col < grid.width; ++col, ++cell) {
            char tile = line[col];
            if (tile != '#' && enter_cost(tile) == 0) {
                return 0;
            }

            if (tile == 'S') {
                if (grid.start != NO_CELL) {
                    return 0;
                }
                grid.start = cell;
            } else if (tile == 'G') {
                if (grid.goal != NO_CELL) {
                    return 0;
                }
                grid.goal = cell;
            }

            grid.tile[cell] = tile;
        }
    }

    return grid.start != NO_CELL && grid.goal != NO_CELL;
}

static void reset_search(int count)
{
    for (int cell = 0; cell < count; ++cell) {
        search.distance[cell] = UNREACHED;
        search.predecessor[cell] = NO_CELL;
        search.settled[cell] = 0;
        route.marked[cell] = 0;
    }

    search.distance[grid.start] = 0;
    route.count = 0;
    route.cost = 0;
}

/* Scan in row order to make equal-cost choices reproducible. */
static int closest_unsettled(int count)
{
    int best = NO_CELL;
    int best_distance = UNREACHED;

    for (int cell = 0; cell < count; ++cell) {
        int distance = search.distance[cell];
        if (!search.settled[cell] && distance < best_distance) {
            best = cell;
            best_distance = distance;
        }
    }

    return best;
}

static void relax_neighbor(int from, int to)
{
    int cost = enter_cost(grid.tile[to]);
    if (cost == 0 || search.settled[to]) {
        return;
    }

    int candidate = search.distance[from] + cost;
    if (candidate < search.distance[to]) {
        search.distance[to] = candidate;
        search.predecessor[to] = from;
    }
}

static void expand_cell(int cell, int count)
{
    /* Compute the column without pulling in a software division routine. */
    int col = cell;
    while (col >= grid.width) {
        col -= grid.width;
    }

    if (col > 0) {
        relax_neighbor(cell, cell - 1);
    }
    if (col + 1 < grid.width) {
        relax_neighbor(cell, cell + 1);
    }
    if (cell >= grid.width) {
        relax_neighbor(cell, cell - grid.width);
    }
    if (cell + grid.width < count) {
        relax_neighbor(cell, cell + grid.width);
    }
}

static enum Result find_route(void)
{
    int count = grid.width * grid.height;
    reset_search(count);

    for (;;) {
        int cell = closest_unsettled(count);
        if (cell == NO_CELL) {
            return NO_ROUTE;
        }
        if (cell == grid.goal) {
            return ROUTE_FOUND;
        }

        search.settled[cell] = 1;
        expand_cell(cell, count);
    }
}

static int reconstruct_route(void)
{
    int limit = grid.width * grid.height;
    int cell = grid.goal;

    while (cell != NO_CELL && route.count < limit) {
        route.cells[route.count++] = cell;
        route.marked[cell] = 1;
        if (cell == grid.start) {
            route.cost = search.distance[grid.goal];
            return 1;
        }

        cell = search.predecessor[cell];
    }

    return 0;
}

static char move_direction(int from, int to)
{
    int difference = to - from;

    if (difference == -grid.width) {
        return 'N';
    }
    if (difference == grid.width) {
        return 'S';
    }

    /* Two horizontal neighbors must be on the same row. */
    int row_end = grid.width;
    while (row_end <= from) {
        row_end += grid.width;
    }

    if (difference == 1 && to < row_end) {
        return 'E';
    }
    if (difference == -1 && to >= row_end - grid.width) {
        return 'W';
    }

    return '?';
}

static int valid_route(const struct Scenario *scenario)
{
    if (route.count - 1 != scenario->expected_steps ||
        route.cost != scenario->expected_cost) {
        return 0;
    }

    int cost = 0;
    for (int step = route.count - 1; step > 0; --step) {
        int from = route.cells[step];
        int to = route.cells[step - 1];
        int tile_cost = enter_cost(grid.tile[to]);

        if (tile_cost == 0 || move_direction(from, to) == '?') {
            return 0;
        }

        cost += tile_cost;
    }

    return cost == route.cost;
}

static void print_grid(void)
{
    char line[MAX_WIDTH + 1];
    int cell = 0;

    for (int row = 0; row < grid.height; ++row) {
        for (int col = 0; col < grid.width; ++col, ++cell) {
            char symbol = grid.tile[cell];
            if (route.marked[cell] && cell != grid.start && cell != grid.goal) {
                symbol = '*';
            }

            line[col] = symbol;
        }

        line[grid.width] = '\n';
        iss_write(1, line, grid.width + 1);
    }
}

static void print_route(void)
{
    iss_puts("Cost: ");
    iss_putint(route.cost);
    iss_puts("  Steps: ");
    iss_putint(route.count - 1);
    iss_puts("\nMoves: ");

    for (int step = route.count - 1; step > 0; --step) {
        iss_putchar(move_direction(route.cells[step], route.cells[step - 1]));
    }

    iss_putchar('\n');
}

static int run_scenario(const struct Scenario *scenario)
{
    iss_puts("\n");
    iss_puts(scenario->name);
    iss_putchar('\n');

    enum Result result = INVALID_MAP;
    if (load_grid(scenario)) {
        result = find_route();
    }

    if (result != scenario->expected) {
        iss_puts("FAIL: unexpected search result\n");
        return 0;
    }

    if (result == INVALID_MAP) {
        iss_puts("Invalid map rejected\n");
        return 1;
    }

    if (result == ROUTE_FOUND) {
        if (!reconstruct_route() || !valid_route(scenario)) {
            iss_puts("FAIL: incorrect route\n");
            return 0;
        }

        print_grid();
        print_route();
    } else {
        print_grid();
        iss_puts("No route\n");
    }

    return 1;
}

int main(void)
{
    int passed = 0;
    int total = sizeof(scenarios) / sizeof(scenarios[0]);

    iss_puts("Weighted grid route planner\n");
    for (int index = 0; index < total; ++index) {
        passed += run_scenario(&scenarios[index]);
    }

    iss_putchar('\n');
    iss_putint(passed);
    iss_putchar('/');
    iss_putint(total);
    iss_puts(" scenarios passed\n");

    return passed == total ? 0 : 1;
}
