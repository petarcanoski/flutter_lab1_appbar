# Exam Schedule – Lab 1

**Course:** Mobile Information Systems  
**Student index:** 233053

A Flutter application that displays an exam schedule. It shows a chronologically sorted list of exams and a detailed view for each exam with a countdown until the exam starts.

## Features

### Home screen (exam list)
- AppBar title: **"Exam Schedule - 233053"**
- List of **12 exams**, each displayed in a `Card` with:
  - subject name
  - exam date (📅 `Icons.calendar_today`)
  - exam time (🕒 `Icons.access_time`)
  - rooms where the exam is held (🚪 `Icons.meeting_room`)
- Exams are **sorted chronologically** by date and time
- **Different colors** for past and upcoming exams:
  - upcoming: colored (indigo) card with an accent stripe and an "Upcoming" chip
  - past: grey card, struck-through subject name and a "Passed" chip
- A **badge** at the bottom of the screen showing the total number of exams

### Detailed exam view
- Opens when a card is tapped
- Shows the subject name, status, date, day of the week, time and all rooms
- Shows the **time remaining** until the exam in the format **"X days, Y hours"**. For exams that have already passed, it shows how long ago they took place.

## Technical details
- Static (hardcoded) list of exams
- Named parameters in all constructors (`Exam`, `ExamCard`, `ExamCountBadge`, `InfoRow`, `ExamDetailScreen`)
- Code organized into folders: `models`, `screens`, `widgets` (plus `data` and `utils`)

## Project structure
```
lib/
├── main.dart                       # App entry point and theme
├── models/
│   └── exam.dart                   # Exam model (subjectName, dateTime, rooms)
├── data/
│   └── exams_data.dart             # Static list of exams
├── utils/
│   └── formatters.dart             # Date/time and "X days, Y hours" formatting
├── screens/
│   ├── exam_list_screen.dart       # Home screen with the exam list
│   └── exam_detail_screen.dart     # Detailed exam view
└── widgets/
    ├── exam_card.dart              # Card for a single exam
    ├── exam_count_badge.dart       # Bottom badge with the total number of exams
    └── info_row.dart               # Icon + label + value row used in the details
test/
└── widget_test.dart                # Widget and unit tests
```

## Running the app
```bash
flutter pub get
flutter run
```

Running the tests:
```bash
flutter test
```

## Screenshots

| Home screen | Exam details (upcoming) | Exam details (past) |
|:-----------:|:-----------------------:|:-------------------:|
| ![Home screen](screenshots/home.png) | ![Upcoming exam details](screenshots/detail_upcoming.png) | ![Past exam details](screenshots/detail_past.png) |
