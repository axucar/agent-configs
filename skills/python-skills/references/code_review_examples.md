# Code Review Reference

Perform a code review applying the principles from *Clean Code* by Robert C. Martin and *A Philosophy of Software Design* by John Ousterhout.

In addition, incorporate the best practices below. If any of these patterns or book principles are not followed, flag them as improvements.

---

## Pattern 1: Avoid Passing AWS Sessions to Constructors

Only pass the dependencies truly required for an object to perform its tasks. If an object requires a database or message queue, pass only those connections directly.

**Bad:**
```python
class MyObject:
    def __init__(self, aws_session):
        self.db = setup_postgres_with_aws(aws_session)
        self.kafka = setup_kafka_with_aws(aws_session)
```

**Good:**
```python
class MyObject:
    def __init__(self, db_connection, kafka_client):
        self.db = db_connection
        self.kafka = kafka_client
```

---

## Pattern 2: Avoid Calling Constructors from a Constructor

Use dependency injection instead of instantiating objects inside a constructor. The exception is constructors called from the module's `main` function.

**Bad:**
```python
class SomeClass:
    def __init__(self) -> None:
        self.foo = "foo"

class Pricer:
    def __init__(self) -> None:
        self.s1: SomeClass = SomeClass()  # constructor called inside constructor

    def do_stuff(self) -> None:
        print(self.s1.foo)

def main() -> None:
    p = Pricer()
    p.do_stuff()

if __name__ == "__main__":
    main()
```

**Good:**
```python
class SomeClass:
    def __init__(self) -> None:
        self.foo = "foo"

class Pricer:
    def __init__(self, some_class: SomeClass) -> None:
        self.s1 = some_class  # injected

    def do_stuff(self) -> None:
        print(self.s1.foo)

def main() -> None:
    some_class = SomeClass()
    p = Pricer(some_class)
    p.do_stuff()

if __name__ == "__main__":
    main()
```

---

## Pattern 3: Do Not Silently Ignore Unknown Messages

Assert that incoming values belong to a known set. Never silently fall through with an empty return or no-op when an unexpected value is encountered.

**Bad:**
```python
data_type: str = input.data["type"]
if data_type == "fund":
    return self._process_event_fund(input)
elif data_type == "pnl":
    return self._process_event_pnl(input)
else:
    return []  # silently ignores unknown types
```

**Good:**
```python
data_type: str = input.data["type"]
assert data_type in ("fund", "pnl", "in"), f"Unknown data type: {data_type}"
if data_type == "fund":
    return self._process_event_fund(input)
elif data_type == "pnl":
    return self._process_event_pnl(input)
else:
    return []
```

---

## Pattern 4: Avoid Mutable Default Arguments

Python reuses the same mutable object across calls when used as a default argument.

- **Don't:** Use mutable objects (lists, dicts) as default function arguments.
- **Do:** Use `None` as the default and create a new mutable object inside the function if needed.

---

## Pattern 5: Avoid Catching Broad Exceptions

Generic exception handling (e.g., `except Exception`) masks failures and prevents proper error propagation.

- **Don't:** Catch broad exceptions just to log or print them.
- **Do:** Allow exceptions to propagate. Only catch specific, expected exceptions when there is a clear recovery strategy. Document any intentional exception handling.

---

## Pattern 6: Utility/Library Modules Must Not Depend on Application Modules

- **Don't:** Let utility or library modules import or logically depend on application-specific modules.
- **Do:** Keep utility/library modules self-contained and independently testable.

---

## Pattern 7: Maintain a Single Source of Truth for Documentation

- **Avoid** duplicating information across wikis, READMEs, shared docs, etc.
- **Avoid** sharding related steps across multiple documents.
- **Avoid** leaving stale documents active – retire or mark them obsolete when replaced.
- **Do** centralize documentation in the project's primary indexed location. Link to external resources rather than duplicating content.

---

## Pattern 8: Limit the Use of Dynamic Configuration

- **Avoid** using feature flags or parameter stores to control routine code behavior.
- **Do** use pull requests and standard deployment pipelines for code changes.
- **Only use dynamic config** when absolutely necessary:
  - *Feature rollouts:* Temporarily disable a feature if issues arise; remove the flag after rollout.
  - *Kill switches:* Quickly disable dangerous production code in emergencies.

---

## Pattern 9: Handle Closures Carefully

Closures capture variables **by reference**, not by value, which can cause unexpected behavior (e.g., all closures in a loop returning the last value).

- **Do** bind loop variables explicitly as default parameters: `def inner(j=i): ...`
- **Do** consider alternatives if closures risk data leakage or are hard to debug.
- **Do** test closures thoroughly, especially inside loops or with mutable variables.

---

## Pattern 10: Avoid Pseudo-Unique Values as Unique Keys

Do not use values like timestamps as unique keys – they are not guaranteed to be unique and can cause collisions.

---

## Pattern 11: Do Not Sacrifice Code Quality for Feature Delivery

- **Detect incremental complexity:** Flag changes that add multiple special cases or bloated conditional logic.
- **Prioritize maintainability:** Reject changes that increase tight coupling or reduce modularity.
- **Advocate refactoring:** Simplify complex functions and improve structure continuously.
- **Emphasize thoughtful reviews:** Ask, *"Does this change make future development harder?"*
- **Insist on automated testing:** A comprehensive test suite is required to catch regressions.
- **Evaluate alternatives:** Pause to explore solutions that preserve overall code health.

---

## Pattern 12: Enforce Read-Only Mode at the Resource Level

If a function or class accepts a `read_only` parameter, enforce it at the resource level – not just by convention. Write attempts should fail immediately and clearly.

**Bad:**
```python
engine = create_engine(f"sqlite:///{db_path}")  # read_only is ignored; DB is writable
```

**Good:**
```python
if read_only:
    engine = create_engine(f"sqlite:///{db_path}?mode=ro&uri=true")
else:
    engine = create_engine(f"sqlite:///{db_path}")
```
