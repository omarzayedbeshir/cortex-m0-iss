# Hospital registration desk scaffold

`prog.c` has the course C runtime, the visit record and storage, and function
stubs with implementation notes. The team will implement the program below the
runtime marker.

## Function assignments

| Member | Responsibility | Functions |
| --- | --- | --- |
| Member A | Read and validate user input | `read_line`, `ask_number`, `ask_name`, `ask_department`, `ask_visit` |
| Member B | Register visits and manage the patient queue | `register_patient`, `first_in_queue`, `call_next_patient`, `discharge_patient` |
| Member C | Display visits, report totals, and connect the menu | `print_visit`, `find_patient`, `list_patients`, `print_summary`, `print_menu`, `main` |

Member B uses Member A's input helpers and Member C's `print_visit`.
Member C connects the completed actions in `main`. Keep the scaffold's function
signatures and return conventions so everyone can work in parallel.

## Build and verify

From the repository root, build with the course helper and GNU Arm tools on PATH.

```sh
python3 csce2303-m0-iss-student-v1.1/tools/build_dump.py bonus/hospital-registration/prog.c
```

The starter compiles. While `ask_number` is still a stub, the menu treats its
return value as EOF and exits. For the completed bonus, check that the team's
implementation meets the 300-line C requirement. Run the same dump and scripted input on `iss.py` and refiss v1.1.
Use fictional visits to test priority ordering, visits with equal priority,
invalid input, a full registry, and EOF partway through registration.
