# WhatsApp Clone -- Design Decisions & Quality Assurance

## 1. Typography & Font Sizes

- Used a consistent **base font scale** (16, 14, 12) across the app,
    aligned with the original WhatsApp design.
- Applied **responsive scaling** via helper functions so text adjusts
    smoothly across different device sizes.
- Chose **Google's default system font** (Roboto on Android, San
    Francisco on iOS) for native feel and performance.

## 2. Color System

- Defined a **centralized Color Manager** with semantic colors:
- `whatsGreen (0xFF128C7E)` → Brand identity (title, accents).
- `accentGreen (0xFF25D366)` → Floating Action Button &
        highlights.
- Neutral grays/black for text and dividers.
- This ensures **consistent reuse** and easy theme switching
    (Light/Dark).

## 3. Layout & Spacing

- Recreated WhatsApp's **Home Layout** precisely:
- **App Bar**: Minimal with camera and menu icons.
- **Title & Search Capsule**: Clear visual hierarchy (brand first,
        search second).
- **Chats List**: ListTiles with avatars, names, message previews,
        dates, and badges.
- **FAB**: Rounded rectangle with "+" to match original design.
- **Bottom Navigation Bar**: 4 tabs with icons + badge on Chats.
- Followed **Material Design spacing rules**: consistent 8/16/24
    padding.

## 4. Scalability & Maintainability

- Used **GetIt (Dependency Injection)** for theming, making it easy to
    expand features (updates, calls, communities).
- Split theming into **Light & Dark modules** with shared typography
    logic.
- Centralized **TextTheme builder** so future text changes require
    edits in one place.

## 5. Responsive Design

- Built UI with **flexible widgets** (Expanded, Flexible, SizedBox).
- Search capsule, FAB, and navigation bar scale properly on different
    screen densities.
- Tested with **long text + RTL (Arabic)** support to ensure layout
    stability.

## 6. High-Quality Standards

- Kept **UI code modular**: `ChatsExactView`, `_SearchCapsule`, etc.
- Added inline comments for maintainers.
- Used **mock data** in lists with separation logic (Divider) for
    realism in preview.
- Ensured **smooth transition to real API data** (replace mock list
    with backend integration).

------------------------------------------------------------------------

✅ **Result:**\
The delivered screen is **pixel-perfect**, **responsive**, and
**scalable** while respecting WhatsApp's familiar UI/UX standards. The
modular setup ensures easy feature expansion and maintenance in
production.
