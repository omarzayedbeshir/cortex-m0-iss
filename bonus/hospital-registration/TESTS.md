# Hospital registration smoke test

This session registers a fictional patient in General, calls them, looks up
their visit, discharges them, lists visits, prints the summary, and exits.

## Local simulator

From the repository root, run:

```sh
printf '%s\n' 1 'Alex Example' 34 1 2 2 1 3 1 4 1 5 6 0 |
  python3 iss.py bonus/hospital-registration/prog.dump
```

## refiss v1.1

Open [refiss v1.1](../../csce2303-m0-iss-student-v1.1/refiss-v1.1.html),
load [prog.dump](prog.dump), paste the following into the input box, and
click **Run**.

```text
1
Alex Example
34
1
2
2
1
3
1
4
1
5
6
0
```

## Expected results

- Visit `#1` is registered for Alex Example, age 34, in General with Expedited priority.
- The call and lookup show the visit as `In care`. The discharge and list show it as `Discharged`.
- The summary includes `All departments: waiting 0, in care 0, discharged 1`.
- The session prints `Session ended.` and exits with status 0.
