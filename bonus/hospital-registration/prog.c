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
    MAX_VISITS = 32,
    MAX_NAME = 31,
    LINE_SIZE = 64,
    DEPARTMENT_COUNT = 3,
    PRIORITY_COUNT = 2
};

enum LineStatus {
    LINE_OK,
    LINE_INVALID,
    LINE_END
};

enum VisitStatus {
    WAITING,
    IN_CARE,
    DISCHARGED
};

struct Visit {
    char name[MAX_NAME + 1];
    int age;
    int department;
    int priority;
    enum VisitStatus status;
};

/* Visit IDs start at 1. Array indices and department indices start at 0. */
static struct Visit visits[MAX_VISITS];
static int visit_count;

static const char *const departments[DEPARTMENT_COUNT] = {
    "General", "Pediatrics", "Orthopedics"
};

static const char *const priorities[PRIORITY_COUNT] = {
    "Routine", "Expedited"
};

/* Input helpers */

static enum LineStatus read_line(char line[LINE_SIZE]) {
    /* TODO: Read an answer with iss_getchar. Handle CRLF, EOF and long lines.
       Consume the entire line even if the answer cannot fit in the buffer. */
    return LINE_END;
}

static int ask_number(const char *prompt, int minimum, int maximum) {
    /* TODO: Prompt until the answer is a whole number in range or input ends.
       Check the range while parsing so a long number cannot overflow. */
    return -1;
}

static int ask_name(char name[MAX_NAME + 1]) {
    /* TODO: Read a nonempty name of at most MAX_NAME printable characters.
       Trim surrounding whitespace. Return 1 on success or 0 at EOF. */
    return 0;
}

static int ask_department(void) {
    /* TODO: Print the numbered department list and return its selected array
       index, or -1 on EOF. */
    return -1;
}

static int ask_visit(void) {
    /* TODO: Read an existing visit ID and return its array index.
       Handle an empty registry or EOF by returning -1. */
    return -1;
}

/* Registration and queue */

static void register_patient(void) {
    //check capacity
    if (visit_count >= MAX_VISITS) {
        iss_puts("Visit registry is full.\n");
        return;
    }
    //get name
    char name[MAX_NAME + 1];
    if (!ask_name(name)) {
        return;
    }
    //get age
    int age = ask_number("Age (0-130): ", 0, 130);
    if (age < 0) {
        return;
    }
    //get department
    int department = ask_department();
    if (department < 0) {
        return;
    }

    iss_puts("Priority (1. Routine, 2. Expedited)\n");
    int priority_choice = ask_number("Priority (1-2): ", 1, PRIORITY_COUNT);
    if (priority_choice < 0) {
        return;
    }

    struct Visit* visit = &visits[visit_count];
    int i = 0;
    while (name[i] != '\0') {
        visit->name[i] = name[i];
        ++i;
    }
    //null terminator
    visit->name[i] = '\0';

    visit->age = age;
    visit->department = department;
    visit->priority = priority_choice - 1;
    visit->status = WAITING;

    ++visit_count;

    iss_puts("Registered visit #");
    iss_putint(visit_count);
    iss_putchar('\n');
}

static int first_in_queue(int department) {
    int best_index = -1;
    int best_priority = -1;

    for (int index = 0; index < visit_count; ++index) {
        const struct Visit* visit = &visits[index];
        if (visit->department == department && visit->status == WAITING) {
            //ignore when priority equal
            if (visit->priority > best_priority) {
                best_priority = visit->priority;
                best_index = index;
            }
        }
    }

    return best_index;
}

static void call_next_patient(void) {
    // get departmen
    int department = ask_department();
    if (department < 0) {
        return;
    }

    //get the patient with higher priorty
    int index = first_in_queue(department);
    if (index < 0) {
        iss_puts("No waiting patients in ");
        iss_puts(departments[department]);
        iss_puts(".\n");
        return;
    }

    // patient to IN_CARE 
    visits[index].status = IN_CARE;
    //show theri info
    iss_puts("Calling next patient:\n");
    print_visit(index);
}

static void discharge_patient(void) {
    // look for existing visit by id
    int index = ask_visit();
    if (index < 0) {
        return;
    }

    // check status is in_care
    if (visits[index].status != IN_CARE) {
        iss_puts("Visit is not currently in care.\n");
        return;
    }

    // update status to DISCHARGED
    visits[index].status = DISCHARGED;
    iss_puts("Discharged patient:\n");
    print_visit(index);
}

/* Display and menu */

static void print_visit(int index) {
    const char *const status_names[] = {
        [WAITING] = "Waiting",
        [IN_CARE] = "In care",
        [DISCHARGED] = "Discharged"
    };
    const struct Visit *visit = &visits[index];

    iss_putchar('#');
    iss_putint(index + 1);
    iss_puts(" | ");
    iss_puts(visit->name);
    iss_puts(" | Age ");
    iss_putint(visit->age);
    iss_puts(" | ");
    iss_puts(departments[visit->department]);
    iss_puts(" | ");
    iss_puts(priorities[visit->priority]);
    iss_puts(" | ");
    iss_puts(status_names[visit->status]);
    iss_putchar('\n');
}

static void find_patient(void) {
    int index = ask_visit();
    if (index >= 0) {
        print_visit(index);
    }
}

static void list_patients(void) {
    if (visit_count == 0) {
        iss_puts("No registered visits.\n");
        return;
    }

    iss_puts("Visits in registration order\n");
    for (int index = 0; index < visit_count; ++index) {
        print_visit(index);
    }
}

static void print_counts(const char *label, const int counts[]) {
    iss_puts(label);
    iss_puts(": waiting ");
    iss_putint(counts[WAITING]);
    iss_puts(", in care ");
    iss_putint(counts[IN_CARE]);
    iss_puts(", discharged ");
    iss_putint(counts[DISCHARGED]);
    iss_putchar('\n');
}

static void print_summary(void) {
    int total[DISCHARGED + 1];
    total[WAITING] = 0;
    total[IN_CARE] = 0;
    total[DISCHARGED] = 0;

    for (int department = 0; department < DEPARTMENT_COUNT; ++department) {
        int counts[DISCHARGED + 1];
        counts[WAITING] = 0;
        counts[IN_CARE] = 0;
        counts[DISCHARGED] = 0;

        for (int index = 0; index < visit_count; ++index) {
            const struct Visit *visit = &visits[index];
            if (visit->department == department) {
                ++counts[visit->status];
            }
        }

        print_counts(departments[department], counts);
        for (int status = WAITING; status <= DISCHARGED; ++status) {
            total[status] += counts[status];
        }
    }

    print_counts("All departments", total);
}

static void print_menu(void) {
    iss_puts("\n"
             "1. Register patient\n"
             "2. Call next patient\n"
             "3. Find visit\n"
             "4. Discharge patient\n"
             "5. List visits\n"
             "6. Department summary\n"
             "0. Exit\n");
}

int main(void) {
    iss_puts("Hospital registration desk\n");

    for (;;) {
        print_menu();
        int choice = ask_number("Choice: ", 0, 6);
        if (choice <= 0) {
            break;
        }

        switch (choice) {
        case 1:
            register_patient();
            break;
        case 2:
            call_next_patient();
            break;
        case 3:
            find_patient();
            break;
        case 4:
            discharge_patient();
            break;
        case 5:
            list_patients();
            break;
        case 6:
            print_summary();
            break;
        }
    }

    iss_puts("Session ended.\n");
    return 0;
}
