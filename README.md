# Student Grade Tracker App

A premium, modern Flutter application built to help students track their subject scores, dynamically monitor grades, and view comprehensive academic performance summaries.

---

## Key Features

1. **Three Primary Screens**:
   - **Add Subject Form**: An elegant form to add subject records. Fully validated to prevent empty names and verify that scores are valid integers between 0 and 100.
   - **Subject List**: A list of all recorded subjects displayed inside beautiful cards featuring custom-colored grade badges and interactive swipe-to-delete functionality (`Dismissible`).
   - **Performance Summary**: A real-time analytical dashboard presenting the total subjects count, average score percentage, overall GPA grade, passing rate ratio, and categorized passing vs. attention-needing subject tags.

2. **State Management with Provider**:
   - The application manages its entire lifecycle using `ChangeNotifier` and the `provider` package.
   - **Zero `setState` calls** are used in the entire codebase, promoting proper Separation of Concerns, clean lifecycles, and testability.

3. **Dynamic Custom Themes**:
   - Offers custom Light and Dark theme configurations with no standard defaults.
   - **Zero hardcoded colors** in UI component styling. All colors are retrieved from `Theme.of(context)` properties or custom `ColorScheme` tokens.
   - Leverages a custom `ThemeExtension` called `GradeColors` to fetch grade-specific badge colors (Emerald for A, Blue for B, Amber for C, Coral Red for F) dynamically from the active theme.

4. **Modern UI Design**:
   - Premium aesthetic with rounded card layouts, smooth state transitions, micro-interactions, distinct typography hierarchy, clear layout grids, and modern text input decorations.

---

## Architecture & Code Structure

The code is structured cleanly into logical directories under `lib/`:

*   **`lib/models/subject.dart`**: Defines the `Subject` class with a `name` and a private `_mark` field, alongside a `grade` getter calculating the grade letter (A, B, C, or F).
*   **`lib/providers/grade_provider.dart`**: Inherits from `ChangeNotifier`. Manages the list of subjects, current active tab page index, and theme mode toggle state. Utilizes functional programming (.map() and .where()) to aggregate student scores.
*   **`lib/theme/app_theme.dart`**: Implements custom `ThemeData` definitions for Light and Dark themes, as well as the `GradeColors` custom `ThemeExtension`.
*   **`lib/screens/`**:
    *   `home_layout.dart`: The core layout container housing the theme toggle `AppBar` and the tabs switching `BottomNavigationBar`.
    *   `add_subject_screen.dart`: Subject details input form with interactive error validations.
    *   `subject_list_screen.dart`: List builder showing subjects and allowing swipe-to-delete actions.
    *   `summary_screen.dart`: Aggregate stats panel displaying ratios and lists generated using `.where()` and `.map()`.

---

## How to Get Started

### Prerequisites

To run this project, make sure you have the following installed on your machine:
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (version 3.22.x or later recommended)
- [Dart SDK](https://dart.dev/get-started) (version 3.12.x or later)
- An emulator or a physical device connected to your workstation.

### Installation

1.  **Clone the Repository**:
    ```bash
    git clone <repository-url>
    cd grade_tracker
    ```

2.  **Install Dependencies**:
    Run the following command to download and install the required packages (specifically the `provider` package):
    ```bash
    flutter pub get
    ```

3.  **Run Code Analysis**:
    To confirm there are no lint or compile-time warnings, run:
    ```bash
    flutter analyze
    ```

4.  **Run the App**:
    Deploy and run the app on your selected active simulator or device:
    ```bash
    flutter run
    ```

---

## Grade Boundaries Reference

-   **Grade A**: Score $\geq$ 80
-   **Grade B**: Score $\geq$ 65
-   **Grade C**: Score $\geq$ 50
-   **Grade F**: Score $<$ 50 (Fail)
