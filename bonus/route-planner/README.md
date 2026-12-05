# Weighted grid route planner

This bonus program uses Dijkstra's algorithm to find the lowest-cost route
between two points on a grid. Digits give the cost of entering a tile, dots
and the goal cost one, and walls are impassable. The program prints each
route as an overlay and a sequence of compass directions.

The program takes no input. Its five scenarios check a detour around expensive
terrain, a winding corridor, adjacent endpoints, a disconnected goal, and an
invalid map. It exits with status 0 if all five checks pass and 1 otherwise.

Run the prebuilt dump from the repository root.

```sh
python3 iss.py bonus/route-planner/prog.dump
```

To run the same dump in refiss, open the course's `refiss-v1.1.html`, load
`prog.dump` with the file picker, and run it with the input field empty.
Both simulators print `5/5 scenarios passed` and exit with status 0. Their
stdout and all 58,100 instruction trace lines matched in both CPU modes.

To rebuild the dump with GNU Arm GCC and binutils on PATH, run the supplied
course helper from the repository root.

```sh
python3 csce2303-m0-iss-student-v1.1/tools/build_dump.py bonus/route-planner/prog.c
```
