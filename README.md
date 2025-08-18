# WhatsApp Clone (UI Demo) – Flutter

A lightweight WhatsApp-like UI clone built with **Flutter**.  
This project was created as part of the Zytronic technical task to demonstrate **clean architecture, UI implementation, and code quality** using Flutter.

---

## ✨ Features (UI-only)

- Chats screen with:
  - AppBar + Search capsule (Ask Meta AI or Search)
  - Horizontal filter chips (All / Unread / Favourites / Groups)
  - List of chats (static mock data)
  - Pinned / Muted icons and unread badge
- Bottom navigation bar (Chats / Updates / Communities / Calls)
- Floating Action Button (new chat placeholder)
- Modular, split-code structure (data, logic, ui folders)

---

## 🛠 Tech Stack

- **Flutter** (3.x)
- **Dart**
- **Material 3 widgets**
- Clean project structure:
  - `data/` → models & repos (optional, not implemented in UI-only version)
  - `logic/` → cubits & states (optional, not implemented in UI-only version)
  - `ui/` → views & widgets (current scope)

---

## 📂 Project Structure

lib/
app.dart
main.dart
core/
theme/app_theme.dart
features/
chats/
ui/
view/chats_page.dart
widget/chat_list_tile.dart
widget/filter_chip.dart
widget/search_capsule.dart
widget/bottom_nav.dart

---

## 🚀 How to Run

1. Clone the repo:

   ```bash
   git clone https://github.com/HusseinMohamed99/WhatsApp-Clone.git

2. Install dependencies:

   flutter pub get

3. Run the app:

   flutter run

## 📽️ Demo Video

[![Watch the Demo](https://img.shields.io/badge/Watch-Demo-green?logo=flutter)](https://github.com/user-attachments/assets/84dd071b-a921-4fb9-9bde-f90fd34d7bcd)

## 📸 Screenshots

### Chats Screen

|                                                                                           |                                                                                           |
| ----------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------- |
| ![chat1](https://github.com/user-attachments/assets/d1fc6b52-3a40-4925-bfce-5211cfa5f888) | ![chat2](https://github.com/user-attachments/assets/9dbc08fd-bbad-46e0-b3c2-161d697671cd) |

### Stories Screen

|                                                                                            |                                                                                            |
| ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ |
| ![story1](https://github.com/user-attachments/assets/03955c80-790c-41eb-8ce8-cca5e0c303e3) | ![story2](https://github.com/user-attachments/assets/bb4a13e8-c608-424d-a566-5fa8fac9dd4b) |

### Chat Details

|                                                                                              |                                                                                              |
| -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| ![details1](https://github.com/user-attachments/assets/70bd12d7-b64d-4d4b-9edc-896c79c08984) | ![details2](https://github.com/user-attachments/assets/7e7bb9de-3d56-4eac-aa38-ba5831e6c930) |

📌 Notes

UI-only implementation

No backend, no authentication, no real voice recording.

Static mock data for chat list and messages.

Focus is on:

Clean code organization.

Readable, maintainable widgets.

Production-ready structure (easy to extend with data & logic later).

📄 License

This project is provided for technical evaluation purposes only.
