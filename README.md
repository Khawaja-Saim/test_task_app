# test_task
## Getting Started

This repository contains my Flutter interview assignment.  

## 📦 Dependencies Used & Why
| Dependency              | Version | Why It Was    Used                                                                                                                                                                                                                                                    |
| **flutter_screenutil**  | ^5.9.3  | Used for making the UI fully responsive across different screen sizes (mobile & tablet).                                                                                                                                                                         |
| **provider**            | ^6.1.2  | Used for simple and efficient state management throughout the app.                                                                                                                                                                                               |
| **google_fonts**        | ^6.2.1  | Allows using custom Google Fonts to match the UI design from Figma.                                                                                                                                                                                              |
| **flutter_svg**         | ^2.2.0  | Required to display SVG icons and illustrations used in the design.                                                                                                                                                                                              |
| **table_calendar**      | ^3.2.0  | Used to build the calendar screen as shown in the Figma design. Helps in rendering dates, months, and custom calendar UI.                                                                                                                                        |
| **drag_and_drop_lists** | ^0.4.2  | **Required for the Training Calendar screen.** I used this package to allow users to drag and reorder items (index data) exactly as required in the Figma design. It makes the training list interactive and supports dragging items between lists smoothly. |


Test Task Folder Structure is same as show in documentation

lib/
 ├── models/                            Data models used across the app
 ├── views/                             All UI screens of the application
 ├── controllers/                       Business logic and provider classes
 ├── widgets/                           Reusable custom widgets (buttons, containers, etc.)
 ├── utils/                             App utilities and helper files
 │    ├── constants/                    All constant data used in the app
 │    │     ├── app_colors.dart         Contains app color themes used throughout the UI
 │    │     └── app_images.dart         Contains image paths and asset references
 │    ├── width/                        Width-related utilities used for layout
 │    │     ├── text_width.dart         Handles dynamic text width calculations
 │    │     ├── custom_container.dart   Custom container width handling
 │    │     └── custom_button.dart      Button width/responsive helpers
 └── main.dart                          Entry point of the application




ScreenShot link
https://github.com/Khawaja-Saim/test_task_app/releases/tag/screenshots


video link 
https://github.com/Khawaja-Saim/test_task_app/releases/tag/test_task_video


Apk link
https://github.com/Khawaja-Saim/test_task_app/releases/tag/apk