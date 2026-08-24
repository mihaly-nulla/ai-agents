---
name: solid_and_patterns
description: >-
  Enforces clean architecture, SOLID principles, and Refactoring Guru design patterns
  during code implementation. Provides decision matrices for pattern selection,
  code smell detection, and language-specific refactoring guidance. Activate this skill
  whenever the Developer agent is writing or refactoring production code.
---

# SOLID & Design Patterns Skill

This skill is the Developer agent's engineering handbook. It provides concrete guidance on when and how to apply SOLID principles and design patterns, how to detect code smells that signal violations, and how to refactor toward cleaner architecture.

---

## 🎯 When to Activate

Use this skill when:
- Writing new classes, modules, or services from scratch.
- Refactoring existing code to improve maintainability.
- Choosing between multiple structural approaches for a feature.
- Reviewing code for architectural violations or anti-patterns.

---

## 🏗️ SOLID Principles — Detection & Correction

### S — Single Responsibility Principle

**The Rule**: A class/module should have exactly one reason to change.

**Code Smells That Indicate Violation**:
- A class has methods that serve unrelated domains (e.g., `UserService` with `sendEmail()` and `generateReport()`).
- A file has 10+ imports from different subsystems.
- A function exceeds 30 lines and does parsing, validation, transformation, and persistence in sequence.

**Refactoring Actions**:
1. Extract each responsibility into its own class/module.
2. Compose them via dependency injection in a higher-level coordinator.
3. Name each extracted unit after its single responsibility (e.g., `EmailSender`, `ReportGenerator`).

---

### O — Open/Closed Principle

**The Rule**: Open for extension, closed for modification.

**Code Smells That Indicate Violation**:
- Adding a new variant requires modifying a central `switch`/`if-else` chain.
- New feature types force changes in 3+ existing files.
- A "type" or "kind" string field drives branching logic throughout the codebase.

**Refactoring Actions**:
1. Replace conditional branching with **Strategy** or **Template Method** pattern.
2. Define an interface/abstract class for the varying behavior.
3. Register new variants via configuration, dependency injection, or a registry — not by editing the existing dispatcher.

---

### L — Liskov Substitution Principle

**The Rule**: Subtypes must be substitutable for their base types without altering program correctness.

**Code Smells That Indicate Violation**:
- `isinstance()` / `typeof` / `is` checks that handle subclasses differently.
- Overridden methods that throw `NotImplementedError` for "unsupported" operations.
- Subclass methods that silently ignore parameters the parent class uses.

**Refactoring Actions**:
1. If a subclass cannot honor the full contract of its parent, it should not inherit from it. Use composition instead.
2. Use interface segregation to split the contract into parts that each subclass can fully implement.

---

### I — Interface Segregation Principle

**The Rule**: No client should be forced to depend on methods it does not use.

**Code Smells That Indicate Violation**:
- An interface with 8+ methods where most implementors stub out half of them.
- Classes that implement an interface but leave methods as no-ops or throw exceptions.

**Refactoring Actions**:
1. Split the fat interface into focused role-based interfaces:
   - `IReadRepository` (`findById`, `findAll`)
   - `IWriteRepository` (`save`, `delete`)
   - `ISearchableRepository` (`search`, `filter`)
2. Clients depend only on the interfaces they use.

---

### D — Dependency Inversion Principle

**The Rule**: High-level modules depend on abstractions, not concretions.

**Code Smells That Indicate Violation**:
- `new ConcreteService()` called directly inside business logic.
- Import paths reaching deep into infrastructure layers from domain code.
- Changing a database driver requires editing business logic files.

**Refactoring Actions**:
1. Define an interface/protocol for the dependency.
2. Accept the dependency via constructor injection or function parameter.
3. Wire concrete implementations at the composition root (entry point, DI container, main function).

---

## 🛠️ Design Pattern Selection Matrix

Use this matrix to select the right pattern based on the problem you're solving:

### "I need to..." Decision Guide

| Problem | Recommended Pattern(s) | Anti-Pattern to Avoid |
| :--- | :--- | :--- |
| Create objects without specifying exact class | **Factory Method**, **Abstract Factory** | Hardcoded `new` in business logic |
| Build complex objects step-by-step | **Builder** | Constructors with > 5 parameters |
| Add behavior dynamically without subclassing | **Decorator** | Deep inheritance hierarchies |
| Make incompatible interfaces work together | **Adapter** | Modifying the third-party source |
| Simplify a complex subsystem | **Facade** | Exposing all internal classes publicly |
| Swap algorithms at runtime | **Strategy** | Giant `if/else` or `switch` blocks |
| React to state changes across components | **Observer** | Polling loops or tight coupling |
| Support undo/redo or command queuing | **Command** | Direct method calls with no history |
| Object behavior changes based on internal state | **State** | State-dependent `if/else` chains |
| Define a skeleton algorithm with customizable steps | **Template Method** | Copy-paste code across similar classes |

---

## 🚫 Common Anti-Patterns to Reject

| Anti-Pattern | What It Looks Like | How to Fix |
| :--- | :--- | :--- |
| **God Object** | One class with 500+ lines managing everything | Extract responsibilities into focused services |
| **Shotgun Surgery** | Adding a feature requires changes in 10+ files | Consolidate related logic into a cohesive module |
| **Primitive Obsession** | Passing `(str, str, int, bool)` instead of a value object | Create domain types (e.g., `Email`, `Money`, `DateRange`) |
| **Feature Envy** | A method spends more time accessing another class's data than its own | Move the method to the class whose data it uses |
| **Speculative Generality** | Abstract classes with a single implementation "just in case" | Delete the abstraction until a second use case actually appears |
| **Spaghetti Callbacks** | Deeply nested callback chains (callback hell) | Refactor to async/await, Promises, or reactive streams |

---

## 🌐 Language-Specific Refactoring Guidance

### Python
- Use `@dataclass` or `attrs` for value objects (replaces verbose `__init__`/`__eq__`/`__repr__`).
- Use `abc.ABC` and `@abstractmethod` for interfaces.
- Use `typing.Protocol` for structural (duck-type) interfaces.
- Prefer composition via `__init__` injection over deep inheritance.

### TypeScript
- Use `interface` for contracts, `type` for unions/intersections.
- Use `readonly` properties on DTOs and value objects.
- Use discriminated unions (tagged unions) instead of `instanceof` checks.
- Prefer pure functions and explicit dependency parameters over class hierarchies.

### Go
- Define small interfaces at the consumer side (not the provider).
- Accept interfaces, return structs.
- Use function types as single-method interfaces for simplicity.
- Prefer composition via embedding over OOP-style inheritance.

### Java
- Use `record` types for immutable data carriers.
- Use `Optional<T>` instead of nullable returns.
- Use `sealed` interfaces (Java 17+) for closed type hierarchies.
- Use `@Inject` / `@Autowired` for dependency inversion in Spring.

### Rust
- Use `trait` for polymorphism, `enum` for closed variant sets.
- Use `Result<T, E>` for error handling — never `panic!` in library code.
- Prefer trait objects (`dyn Trait`) for runtime polymorphism, generics (`impl Trait`) for compile-time.
- Use the newtype pattern for domain types (`struct Email(String)`).
