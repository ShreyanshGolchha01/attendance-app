# Attendance Pro - Flutter Attendance Management App

A professional attendance management application designed specifically for teachers to record attendance through video-based capture, manage attendance history, generate reports, and provide a secure, seamless login system with a PIN-based quick access feature.

## 🎯 Features

### Authentication
- **Login with Remember Me** - Secure login with teacher credentials
- **PIN Login System** - Google Pay-style 4-digit PIN for quick access
- **PIN Creation** - Set up PIN after enabling Remember Me
- **Biometric-style Security** - Smooth PIN verification with haptic feedback

### Attendance Management
- **Record Attendance** - Video-based attendance capture with:
  - Attendance details form (Period Name, Number, Date)
  - Mock camera interface with flash toggle
  - Adjustable shutter speed
  - Recording timer
  - Upload progress simulation
  
- **Attendance History** - View all past attendance records with:
  - Search functionality
  - Period-wise filtering
  - Attendance percentage display
  - Detailed record view
  
- **Export Attendance** - Export attendance data to Excel:
  - Date range selection
  - Format selection (Excel .xlsx)
  - Mock file generation

### Settings
- **Dark Mode** - Toggle between light and dark themes
- **Edit Profile** - Update teacher information
- **Reset PIN** - Change security PIN
- **About App** - Version and app information
- **Privacy Policy** - Privacy information
- **Logout** - Secure logout with confirmation

## 🎨 Design Features

### Professional UI
- **Deep Royal Blue** (#1E3A8A) primary color scheme
- **Gradient Backgrounds** - Smooth color transitions
- **Material 3 Design** - Modern Flutter design system
- **Rounded Corners** - Consistent 12-16px border radius
- **Card-based Layouts** - Clean information hierarchy
- **Smooth Shadows** - Subtle elevation effects

### Animations
- **Screen Transitions** - Fade and slide effects
- **Button Interactions** - Ripple and scale animations
- **PIN Keypad** - Bounce and haptic feedback
- **Dashboard Tiles** - Staggered entrance animations
- **Loading States** - Smooth progress indicators

### Dark Mode Support
- Automatic theme switching
- Optimized colors for both modes
- Consistent contrast ratios
- Material 3 dark theme implementation

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── attendance_record.dart         # Attendance record model with mock data
│   └── teacher.dart                   # Teacher model
├── screens/
│   ├── loading_screen.dart            # Animated loading/splash screen
│   ├── login_screen.dart              # Main login screen
│   ├── pin_creation_screen.dart       # PIN setup screen
│   ├── pin_login_screen.dart          # Quick PIN login
│   ├── dashboard_screen.dart          # Main dashboard with 4 tiles
│   ├── attendance_form_screen.dart    # Attendance details form
│   ├── camera_screen.dart             # Mock camera interface
│   ├── upload_screen.dart             # Video upload and success
│   ├── attendance_history_screen.dart # History with search
│   ├── export_attendance_screen.dart  # Export functionality
│   └── settings_screen.dart           # App settings
├── theme/
│   └── app_theme.dart                 # Theme configuration
└── utils/
    ├── theme_provider.dart            # Theme state management
    └── auth_provider.dart             # Authentication state
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone or navigate to the project directory:**
   ```bash
   cd attend
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1              # State management
  shared_preferences: ^2.2.2    # Local storage
  intl: ^0.19.0                # Date formatting
  flutter_animate: ^4.5.0      # Animations
  camera: ^0.10.5+9            # Camera mock
  video_player: ^2.8.2         # Video playback
  excel: ^4.0.2                # Excel export mock
  path_provider: ^2.1.2        # File paths
```

## 🎮 Mock Data

The app uses mock data for demonstration:

### Mock Login Credentials
- **Any Teacher ID** and **Any Password** will work
- Example: ID: `T12345`, Password: `password`

### Mock Attendance Records
- 6 pre-populated attendance records
- Various subjects: Mathematics, Physics, Chemistry, etc.
- Attendance percentages: 84% - 98%
- Different dates and periods

### Mock Features
- Camera recording (simulated)
- Video upload progress
- File export (UI only)
- All features demonstrate UI/UX without backend

## 🎯 User Flow

1. **App Launch** → Loading Screen (3 seconds)
2. **First Time Users:**
   - Login Screen → Enter Credentials
   - Check "Remember Me" → Login
   - Create 4-digit PIN → Dashboard

3. **Returning Users (with PIN):**
   - PIN Login Screen → Enter PIN → Dashboard

4. **Record Attendance:**
   - Dashboard → Record Attendance
   - Fill Form (Period, Date, etc.)
   - Mock Camera → Record Video
   - Upload Screen → Success
   - View History or Return to Dashboard

5. **View History:**
   - Dashboard → Attendance History
   - Search/Filter Records
   - Tap to View Details

6. **Export Data:**
   - Dashboard → Export Attendance
   - Select Date Range
   - Generate File (Mock)

7. **Settings:**
   - Dashboard → Settings
   - Toggle Dark Mode
   - Reset PIN
   - Logout

## 🎨 Color Scheme

### Light Mode
- **Primary:** #1E3A8A (Deep Royal Blue)
- **Secondary:** #3B82F6 (Sky Blue)
- **Background:** #F8FAFC (Light Gray)
- **Surface:** #FFFFFF (White)

### Dark Mode
- **Primary:** #3B82F6 (Sky Blue)
- **Background:** #0D0D0D (Dark Gray)
- **Surface:** #1A1A1A (Card Gray)
- **Text:** #E6E6E6 (Light Gray)

### Accent Gradients
- **Primary:** Deep Royal Blue → Sky Blue → Light Blue
- **Red:** Deep Red → Light Red → White (for forms)

## 📱 Responsive Design

- **Mobile:** Single column, full-width components
- **Tablet:** Optimized grid layouts, larger touch targets
- **Adaptive UI:** Works on all screen sizes

## 🔧 State Management

Uses **Provider** for:
- Theme management (light/dark mode)
- Authentication state
- User session management
- PIN storage and verification

## ⚡ Performance

- Smooth 60fps animations
- Efficient widget rebuilding
- Optimized image loading
- Fast navigation transitions

## 🔐 Security Features (UI Demo)

- PIN-based quick access
- Password authentication
- Session management
- Remember Me functionality
- Logout confirmation

## 🎓 Mock Teacher Data

```dart
Teacher ID: T12345
Name: Prof. John Smith
Email: john.smith@university.edu
Department: Computer Science
Phone: +1 234 567 8900
```

## 📝 Notes

- **Frontend Only:** This is a UI/UX demonstration
- **No Backend:** All data is mocked and stored locally
- **No Real Camera:** Camera interface is simulated
- **No File Export:** Export generates UI feedback only
- **Demo Purpose:** Built to showcase design and user experience

## 🎯 Key Highlights

✅ Professional Material 3 Design
✅ Smooth Animations & Transitions
✅ Dark Mode Support
✅ Google Pay-style PIN Login
✅ Complete Attendance Flow
✅ Search & Filter Functionality
✅ Mock Data for Testing
✅ Responsive Layouts
✅ Haptic Feedback
✅ Loading States

## 🛠️ Development

### Run in Debug Mode
```bash
flutter run
```

### Build for Production
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

### Run Tests
```bash
flutter test
```

## 📄 License

This is a demonstration project for educational purposes.

## 👨‍💻 Developer Notes

- Built with Flutter 3.x
- Uses Provider for state management
- Material 3 design implementation
- Responsive and adaptive layouts
- Professional animations throughout
- Mock data for complete flow demonstration

## 🎉 Enjoy!

This app demonstrates a complete, professional attendance management system with modern UI/UX patterns, smooth animations, and intuitive user flow. Perfect for showcasing Flutter development skills!
