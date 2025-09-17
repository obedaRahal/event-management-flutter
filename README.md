# 📱 Event Management System (Flutter)

A complete cross-platform **Event Management System** built with **Flutter** (mobile) and **React** (web), powered by **Laravel + MySQL** backend.  
The system provides both **Admin/Owner dashboards** and **user-friendly mobile applications**, supporting **multi-language, notifications, and real-time features**.

---

## 🚀 Features

### 👤 User
- Avatar selection (Male / Female) on account creation.
- Sign in with email or Google.
- Manage reservations, favorites, and personal settings.
- Multi-language support (Arabic / English).
- Notifications via **Firebase** (mobile).
- Real-time chat & updates with **Pusher**.

---

### 🛠️ Dashboard (Admin & Owner)
- Secure login (email / Google).
- Manage users (view by day/week/month/year).
- Ban/Unban users (1 day – 1 year).
- Manage locations (add / edit / delete / maintenance mode / active mode).
- Manage food & drinks (add / edit / delete, view sales statistics).
- Manage reservations (approve / reject / filter by time, location, type).
- View user reviews & ratings, moderate inappropriate content.
- Add admins to the system.
- Manage financials: revenue, taxes, net profit.
- Export detailed weekly **PDF reports** (most booked locations, top-selling items, growth rate).
- Full analytics dashboard with:
  - User growth charts.
  - Male vs Female ratio.
  - Sales statistics (food, drinks, add-ons).
  - Ratings & average scores.
- Multi-theme support (Light/Dark).
- Multi-language support with **RTL/LTR switching**.
- Notifications management.
- Wallet top-up for users.

---

## 📊 Project Stats
- **APIs used**: 206  
- **Flutter screens**: 85  
- **Backend**: Laravel + MySQL  
- **Mobile notifications**: Firebase  
- **Web notifications**: Pusher  

---

## 🖼️ Screenshots / Demo
> Add here some **screenshots or GIFs** of the mobile app & dashboard.  
For example:  
![Mobile Demo](assets/demo/mobile.gif)  
![Dashboard Demo](assets/demo/dashboard.png)

---

## 🛠️ Tech Stack
- **Frontend Mobile**: Flutter (GetX, Clean Architecture)
- **Frontend Web**: React
- **Backend**: Laravel + MySQL
- **UI/UX Design**: Adobe XD
- **Animation / Promo**: After Effects
- **Version Control**: Git & GitHub

---

## 🏗️ Installation & Setup

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (>= 3.0)
- Android Studio / VS Code
- Emulator or real device

### Run the project
```bash
# Clone repository
git clone https://github.com/obedaRahal/event-management-flutter.git
cd event-management-flutter

# Install dependencies
flutter pub get

# Run on emulator/device
flutter run
