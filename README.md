# 🚗 I Need A Car

A Flutter mobile app for easy car rentals — browse available cars by category, submit rental orders with document verification, and manage your profile — all from your phone.

---

## Features

- **Authentication** — Register, login, forgot password, and persistent session via shared preferences
- **Car Browsing** — Browse cars filtered by category (Sedan, SUV, MPV, Hatchback, etc.) with a live search bar
- **Car Detail & Rental** — View car details, upload KTP & SIM photos, select rental duration (1 day, 3 days, 1 week, 1 month), and submit rental orders
- **Payment Methods** — Cash and bank transfer options
- **Profile Management** — Update name, email, phone number, password, and profile picture
- **Customer Service Chatbot** — In-app webview chatbot for customer support
- **Bottom Navigation** — Home, Help (Chatbot), and Profile tabs

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter / Dart |
| State Management | Provider |
| HTTP Client | `http` package |
| Auth & Storage | `shared_preferences` |
| Environment Config | `flutter_dotenv` |
| Fonts | Google Fonts (Open Sans) |
| Image Upload | `image_picker` |
| Webview | `webview_flutter` |
| Localization/Dates | `intl` |

---

## Getting Started

### Prerequisites

- Flutter SDK `>=2.18.5 <3.0.0`
- Dart SDK
- A running backend API (see environment setup below)

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/i-need-a-car.git
cd i-need-a-car

# Install dependencies
flutter pub get
```

### Environment Setup

Create a `.env` file inside the `lib/` folder:

```env
API_BASE_URL=https://your-api-url.com
```

> A `.env.example` file is included in `lib/` as a reference.

### Run the App

```bash
flutter run
```

---

## Project Structure

```
lib/
├── main.dart                  # App entry point, providers setup
├── splash_screen.dart         # Splash / auth check screen
├── login_page.dart            # Login screen
├── register_page.dart         # Registration screen
├── forget_password.dart       # Forgot password screen
├── home_page.dart             # Home screen with category tabs & search
├── cars_screen.dart           # Car grid listing by category
├── car_detail.dart            # Car detail & rental order form
├── chatbot_page.dart          # Customer service webview
├── profile_page.dart          # User profile management
├── payment_method.dart        # Payment method selection
├── payment_transfer.dart      # Bank transfer payment screen
├── payment_status.dart        # Payment status screen
├── bottom_navigation.dart     # Bottom navigation bar
├── provider/
│   ├── auth.dart              # Auth state (login, register, token)
│   ├── cars.dart              # Cars list + rent car API
│   ├── car.dart               # Single car model provider
│   ├── categories.dart        # Categories list provider
│   └── category.dart          # Single category model
└── model/
    ├── user.dart
    ├── car.dart
    ├── category.dart
    ├── sedan_data.dart
    ├── suv_data.dart
    ├── mpv_data.dart
    ├── hatchback_data.dart (implied)
    └── http_exception.dart
```

---

## API Endpoints Used

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/auth/register` | Register new user |
| POST | `/api/auth/login` | Login |
| GET | `/api/car/showByCategory` | Fetch cars by category |
| POST | `/api/rent/store` | Submit rental order |
| GET/PUT | `/api/user/...` | Profile management |

---

## License

This project is for educational purposes. Feel free to fork and build on it.s