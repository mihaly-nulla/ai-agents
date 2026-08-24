---
name: solid_and_patterns
description: >-
  Guides clean architecture, SOLID principles enforcement, Refactoring Guru design pattern
  selection, anti-pattern detection, and language-specific refactoring.
---

# SOLID & Design Patterns Skill

This skill provides practical engineering rules for enforcing SOLID principles, selecting appropriate design patterns, detecting structural code smells, and refactoring toward maintainable, loosely coupled architectures.

---

## 🎯 When to Activate

Activate this skill when:
- Designing new modules, classes, and service layers.
- Refactoring complex legacy code or untangling architectural debt.
- Choosing structural, creational, or behavioral design patterns.
- Performing architecture and code reviews.

---

## 🏗️ SOLID Principles: Smells & Refactoring Solutions

### 1. Single Responsibility Principle (SRP)
* **Rule**: A module/class has exactly one reason to change.
* **Code Smells**:
  - Class exceeding 300+ lines with unrelated responsibilities.
  - File importing from multiple distinct domains (e.g. database, HTTP client, rendering).
* **Refactoring**: Split into focused domain collaborators; compose them via dependency injection.

### 2. Open/Closed Principle (OCP)
* **Rule**: Open for extension, closed for modification.
* **Code Smells**:
  - Adding a new variant requires appending cases to a central `switch` or `if/else` block.
* **Refactoring**: Replace branching with the **Strategy** or **Registry** pattern. Define a common interface and inject implementations.

### 3. Liskov Substitution Principle (LSP)
* **Rule**: Subtypes must be substitutable for base types without altering correctness.
* **Code Smells**:
  - Subclass methods throwing `NotImplementedError` or `UnsupportedOperationException`.
  - Type-checking (`isinstance`) inside callers to branch on subclass identity.
* **Refactoring**: Favor composition over inheritance; extract specific role interfaces.

### 4. Interface Segregation Principle (ISP)
* **Rule**: Clients should not be forced to depend on methods they do not use.
* **Code Smells**:
  - Fat "God interfaces" where implementors leave unused methods as no-ops.
* **Refactoring**: Split fat interfaces into fine-grained role interfaces (e.g. `IReader`, `IWriter`, `ISearchable`).

### 5. Dependency Inversion Principle (DIP)
* **Rule**: High-level modules depend on abstractions, not concrete implementations.
* **Code Smells**:
  - Direct instantiation (`new ConcreteService()`) inside business logic.
  - Direct imports of infrastructure/database drivers in domain models.
* **Refactoring**: Inject interfaces via constructor parameters or composition roots.

---

## 🛠️ Design Pattern Selection Matrix

| Problem Space | Recommended Pattern | Avoid |
| :--- | :--- | :--- |
| Object creation logic varies by type | **Factory Method** / **Abstract Factory** | Inlined `new` in business logic |
| Complex object with many optional configurations | **Builder** | Constructors with > 4 parameters |
| Dynamically add behavior without subclassing | **Decorator** | Deep inheritance trees |
| Bridge incompatible external APIs | **Adapter** | Modifying external library types |
| Simplify access to complex subsystem | **Facade** | Exposing all subsystem internals |
| Swap algorithms or rules dynamically | **Strategy** | Giant `if/else` ladders |
| Notify multiple subscribers of state changes | **Observer** / **Event Bus** | Tight point-to-point coupling |
| Manage complex state transitions | **State** | Distributed boolean status flags |

---

## 🚫 Critical Anti-Patterns Checklist

* **God Object**: One monolithic class handling orchestration, validation, business logic, and I/O.
* **Shotgun Surgery**: A single feature change forces edits across multiple unrelated files.
* **Primitive Obsession**: Passing naked strings/numbers instead of value objects (`Email`, `UserId`, `Currency`).
* **Feature Envy**: Methods accessing another class's properties more than their own.
* **Speculative Generality**: Interfaces and abstractions with only a single implementation and no immediate need.

---

## 🌐 Language Refactoring Idioms

* **Python**: `@dataclass` / Pydantic for value objects, `abc.ABC` or `typing.Protocol` for contracts, constructor injection.
* **TypeScript**: Strict interfaces, discriminated unions for polymorphic types, `readonly` DTOs, pure functional composition.
* **Go**: Small interfaces defined at consumer side, accept interfaces / return structs, composition via embedding.
* **Rust**: `trait` for polymorphism, `enum` with variants for closed sets, `Result<T, E>` error contracts, newtype pattern.
