<div align="center">

# 🧰 MiniTools

### A sleek collection of everyday utility mini‑apps (Counter • Calculator • BMI • Todo) built with Flutter, Material 3, and scalable architecture.

<p>
	<img alt="Flutter" src="https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter&logoColor=white" />
	<img alt="Dart" src="https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white" />
	<img alt="GetX" src="https://img.shields.io/badge/State%20Management-GetX-purple" />
	<img alt="Platform" src="https://img.shields.io/badge/Platforms-Android%20|%20iOS%20|%20Web%20|%20Desktop-success" />
	<img alt="License" src="https://img.shields.io/badge/License-MIT-green" />
</p>

<sub>Clean code • Modular • Responsive • Extensible</sub>

</div>

---

## ✨ Overview

MiniTools is a consolidated Flutter app showcasing multiple self‑contained utility modules under a unified design system. It demonstrates:

-   Shared UI theme + adaptive layout (phones → tablets → desktop)
-   Separation of concerns (Models • Controllers • Views • Widgets • Providers)
-   Planned integration of REST API data flows (extensible via `providers/` layer)
-   GetX for lightweight, reactive, and testable state management (Todo module candidate)
-   Code patterns recruiters look for: scalability, readability, and feature isolation

> 🔍 Recruiter note: This project is intentionally structured to grow—new tools (e.g., Unit Converter, Weather, Notes) can be dropped in with minimal refactoring.

---

## 🧩 Current Mini Apps

| Tool              | Purpose                    | Highlights                                                  |
| ----------------- | -------------------------- | ----------------------------------------------------------- |
| 🔢 Counter        | Simple increment/decrement | Stateless → state pattern upgrade ready                     |
| 🧮 Calculator     | Basic arithmetic           | Reusable keypad + display widgets                           |
| ⚖️ BMI Calculator | Health metric              | Input validation + derived result styling                   |
| ✅ Todo List      | Task management            | Model mapping + controller abstraction (GetX upgrade ready) |

Planned (Roadmap): 📅 Habit Tracker • 🌤 Weather (REST) • 🔁 Unit Converter • 📝 Notes

---

## 📱 Screenshots

<div align="center">

<!-- Row 1 -->
<img src="assets/screenshots/home.png" alt="Home Screen" width="210" />
<img src="assets/screenshots/counter.png" alt="Counter" width="210" />
<img src="assets/screenshots/calculator.png" alt="Calculator" width="210" />

<!-- Row 2 -->
<img src="assets/screenshots/bmi.png" alt="BMI Calculator" width="210" />
<img src="assets/screenshots/todo.png" alt="Todo List" width="210" />

<br />
<sub>Light / dark, layout and component styling showcased across modules.</sub>

</div>

> Tip: On GitHub these images auto-scale. Adjust `width` values if you add more tools.

---

## 🏗 Architecture & State Management

```
UI (Views & Widgets)  →  Controllers (business & state)  →  Models  →  (Providers / API layer)
```

| Layer          | Responsibility                       | Example                                |
| -------------- | ------------------------------------ | -------------------------------------- |
| `views/`       | Screens & navigation                 | `home_screen.dart` grid launcher       |
| `widgets/`     | Reusable UI atoms                    | Calculator buttons/display             |
| `controllers/` | State + logic (migratable to GetX)   | `todo_controller.dart`                 |
| `models/`      | Data structures & mapping            | `todo.dart` (with `toMap` / `fromMap`) |
| `providers/`   | (Future) REST API clients / services | Placeholder for `TodoApiProvider`      |

### 🧠 GetX (Planned / Integrating)

While the current commit uses a simple controller pattern, the architecture is shaped for GetX adoption:

```dart
// Example (future) GetX controller shape
class TodoController extends GetxController {
	final todos = <Todo>[].obs;
	void add(String title, String desc) =>
		todos.add(Todo(id: DateTime.now().toIso8601String(), title: title, description: desc, isCompleted: false));
}
```

### 🌐 REST API (Planned Integration)

The `providers/` directory is reserved for remote data sources. A future `TodoApiProvider` could look like:

```dart
class TodoApiProvider {
	final client = http.Client();
	Future<List<Todo>> fetchTodos() async {
		final res = await client.get(Uri.parse('https://api.example.com/todos'));
		final data = jsonDecode(res.body) as List;
		return data.map((m) => Todo.fromMap(m)).toList();
	}
}
```

---

## 📁 Project Structure

```
lib/
	main.dart                # App entry (Material 3 theme, adaptive system)
	models/
		todo.dart              # Data model with map serialization
	controllers/
		todo_controller.dart   # Business logic (GetX-ready abstraction)
	providers/               # (Reserved) API/services layer
	views/
		home_screen.dart       # Launcher grid for tools
		counter_screen.dart    # Counter feature
		calculator_screen.dart # Calculator feature
		bmi_screen.dart        # BMI calculator
		todo_list_screen.dart  # Todo feature UI
	widgets/
		calculator_button.dart # Reusable calculator button
		calculator_display.dart# Calculator display component
```

> The modular layout ensures each future tool lives in isolation with minimal coupling.

---

## 🎨 UI & UX Principles

-   Material 3 dynamic theming (light/dark support)
-   Responsive grid (2 • 3 • 4 column breakpoints)
-   Gradient cards with semantic iconography
-   Readability-first typography (Roboto)

---

## 🚀 Getting Started

### Prerequisites

-   Flutter SDK (3.x recommended)
-   Dart 3.x
-   Device/emulator or Chrome (for web)

### Clone & Run

```bash
git clone https://github.com/shahriarnur03/MiniTools.git
cd MiniTools
flutter pub get
flutter run   # (select device)
```

### Optional: Run for Web

```bash
flutter run -d chrome
```

---

## 🧪 Quality & Extensibility

-   Clear separation between presentation & logic
-   Model serialization ready for persistence (SQLite / REST / Hive)
-   Incremental migration path to GetX (or Riverpod, Bloc, etc.)
-   Easy addition of new mini-app modules: replicate existing pattern

---

## 🛣 Roadmap

-   [ ] Migrate Todo feature to GetX reactive state
-   [ ] Add REST-backed Todo sync
-   [ ] Implement local persistence (Hive / Sqflite)
-   [ ] Add Weather tool (OpenWeather API)
-   [ ] Add Unit Converter
-   [ ] Add Notes (rich text + tagging)
-   [ ] Add integration tests (golden + widget tests)

---

## 🤝 Contributing

PRs & issues welcome. Please:

1. Fork & branch (`feat/<name>`)
2. Follow existing folder conventions
3. Keep widgets small & composable
4. Add doc comments for public classes

---

## 📌 Recruiter Highlights

| Skill Area    | Demonstrated                             |
| ------------- | ---------------------------------------- |
| Flutter UI    | Material 3 theming, responsive grid      |
| Architecture  | Modular layering, future-proof providers |
| State Mgmt    | Controller pattern (GetX-ready design)   |
| Data Modeling | `Todo` entity with mapping helpers       |
| Scalability   | Easy addition of new feature modules     |
| Code Quality  | Clean naming, separation of concerns     |

---

## 📄 License

MIT License – feel free to use and extend. (Add full `LICENSE` file if distributing.)

---

## 🙌 Acknowledgments

Inspired by everyday utility apps & Flutter community examples.

---

### ⭐ Support

If this project helps you, consider giving it a star – it motivates further enhancements!

---

### 📬 Contact

Feel free to reach out via GitHub Issues or discussions for suggestions & collaboration ideas.

---

<sub>Built with Flutter ❤ for learning, growth, and rapid prototyping.</sub>
