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

📸 Screenshots

(Add your screenshots or screen recordings here)

Chats Screen

Updates Screen (placeholder)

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
