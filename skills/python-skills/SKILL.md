---
name: python-skills
description: Whenever writing or reviewing Python Code, act as a staff engineer with 20+ years of experience who is a subject matter expert
---

# Python Best Practices

## Rule

ALWAYS keep code quality to that of a staff engineer with 20+ years of experience in addition to common best practices.
**APPLY CLEAN CODE AND SOFTWARE ARCHITECTURE PRINCIPLES** when writing Python code, focusing on simplicity, readability, and maintainable design patterns.

### Clean Code Fundamentals
- **Single Responsibility:** Each function/class should do one thing well
- **Meaningful Names:** Use intention-revealing names for variables, functions, classes
- **Functions:** Keep functions small, one level of abstraction
- **Comments:** Code should be self-documenting; comments explain "why", not "what"
- **Error Handling:** Prefer exceptions over return codes, fail fast

### Architecture Patterns
- **Dependency Injection:** Pass dependencies explicitly, avoid service locators
- **Interface Segregation:** Small, focused interfaces over large ones
- **Composition over Inheritance:** Favor composition for code reuse
- **Immutability:** Use immutable data structures when possible
- **Pure Functions:** Prefer functions without side effects

## Implementation Guidelines

### Function Design
```python
# Good: Single responsibility, clear name, small
def calculate_tax_amount(price: Decimal, tax_rate: Decimal) -> Decimal:
    return price * tax_rate

# Bad: Multiple responsibilities, unclear name
def process_order(order):
    # calculates tax, sends email, updates inventory, logs metrics
    pass
```

### Class Design
```python
# Good: Single responsibility, dependency injection
class OrderProcessor:
    def __init__(self, tax_calculator: TaxCalculator, email_service: EmailService):
        self._tax_calculator = tax_calculator
        self._email_service = email_service

    def process(self, order: Order) -> None:
        tax = self._tax_calculator.calculate(order)
        # Process order logic only
```

### Error Handling
```python
# Good: Specific exceptions, explicit handling
def parse_report_file(file_path: str) -> ReportData:
    if not file_path.endswith('.csv'):
        raise ValueError(f"Expected CSV file, got: {file_path}")

    try:
        return ReportData.from_csv(file_path)
    except FileNotFoundError as err:
        raise ReportNotFoundError(f"Report file not found: {file_path}") from err
```

### Data Structures
```python
# Good: Immutable data class, type hints
@dataclass(frozen=True)
class ReportConfig:
    start_date: date
    end_date: date
    include_files: tuple[str, ...]
```

## Quality Checks
- **Type Safety:** Use type hints consistently
- **Test Coverage:** Write tests for public interfaces
- **Avoid Anti-patterns:** See [Code Review Patterns](./references/code_review_examples.md) for the full list of patterns and examples.
