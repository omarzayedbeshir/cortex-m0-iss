# Hospital registration desk scaffold

`prog.c` has the course C runtime, the visit record and storage, and function
stubs with implementation notes. The team will implement the program below the
runtime marker.

## Team tasks

- **Input** covers line reading, number and name validation, and selecting
  departments and visit IDs.
- **Registration and queue** covers creating visits, calling the next patient,
  and enforcing the Waiting → In care → Discharged transitions.
- **Display and menu** covers visit lookups, listings, department totals, and
  the menu loop that connects the features.

## Build and verify

From the repository root, build with the course helper and GNU Arm tools on PATH.

```sh
python3 csce2303-m0-iss-student-v1.1/tools/build_dump.py bonus/hospital-registration/prog.c
```

The starter compiles and returns status 1 until the menu is implemented. For
the completed bonus, check that the team's implementation meets the 300-line
C requirement. Run the same dump and scripted input on `iss.py` and refiss v1.1.
Use fictional visits to test priority ordering, visits with equal priority,
invalid input, a full registry, and EOF partway through registration.
