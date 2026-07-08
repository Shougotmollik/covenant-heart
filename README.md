<div align="center">
  <br/>
  <img src="assets/images/licon.png" alt="Covenant Hearts Logo" width="120" />
  <br/>
  <br/>

# Covenant Hearts Dating App

**"Where hearts meet in covenant, not convenience."**

A faith-centered Christian dating application built with **Flutter**, designed to help believers find meaningful, covenant-oriented relationships rooted in shared faith.

<br/>

---

<br/>

</div>

## Table of Contents

- [📖 Overview](#-overview)
- [✨ Features](#-features)
- [🏗️ Architecture](#️-architecture)
- [📁 Project Structure](#-project-structure)
- [🔧 Tech Stack](#-tech-stack)
- [🚀 Getting Started](#-getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
  - [Configuration](#configuration)
- [🗺️ Routing](#️-routing)
- [📡 API Integration](#-api-integration)
- [🔐 Authentication Flow](#-authentication-flow)
- [💬 Real-Time Messaging](#-real-time-messaging)
- [💳 Subscriptions](#-subscriptions)
- [🎨 Theming & Design](#-theming--design)
- [📦 Dependencies](#-dependencies)
- [🤝 Contributing](#-contributing)
- [📄 License](#-license)

---

## 📖 Overview

Covenant Hearts is a **Flutter-based mobile application** that provides a safe, intentional dating platform for Christians. Unlike mainstream dating apps, Covenant Hearts puts **faith at the center** — encouraging users to connect prayerfully, share scriptures, and pursue relationships with purpose.

The app follows **Clean Architecture** principles with a clear separation of concerns across presentation, domain, and data layers. State management is handled via **Provider**, with **GetIt** for dependency injection and **GoRouter** for declarative navigation.

---

## ✨ Features

### 👤 Authentication & Onboarding

| Feature | Description |
|---|---|
| **Sign Up** | Register with full name, email, and password |
| **Sign In** | Authenticate with email/password, JWT token management |
| **Forgot Password** | Email-based password reset with OTP verification |
| **OTP Verification** | Verify identity via one-time password codes |
| **Profile Completion** | Multi-step wizard: profile data → questions → photos → verification photo |
| **Edit Profile** | Update personal information, bio, hobbies, preferences |
| **Change Password** | Authenticated password change |

### 🏠 Home Feed (Swipe Cards)

- Browse user profiles presented as **tinder-style swipeable cards**
- **Like** (send match request) or **Dislike** (pass) with a queued action system
- View detailed profile information — bio, faith level, hobbies, lifestyle choices
- **Advertisement banners** displayed within the feed
- **Date-Ready Mode** indicator on profiles

### 💞 Matching System

- **Matches List** — view all mutual matches with mutual interests
- **Like Requests** — incoming likes with accept/reject functionality
- **Match Profile Details** — full profile view of matched users
- **Mutual Interests** — shared hobbies highlighted between matched users

### 🙏 Prayer Feature

- **Prayer Feed** — see prayer requests from the community
- **Create Prayer** — share your own prayer requests
- **Pray for Others** — tap to pray, count increments in real-time
- **My Prayers** — view your own prayer requests and prayer counts
- **Prayer List** — see who has prayed for a specific request

### 💬 Real-Time Messaging

- **Inbox** — list of active conversations with last message preview
- **Real-Time Chat** — WebSocket-powered instant messaging
- **Unread Count** — track unseen messages per conversation
- **Scripture Sharing** — browse and share Bible verses in conversations
- **Block User** — block/unblock chat participants
- **Online Status** — see when other users are active

### 💳 Subscription Plans (RevenueCat)

| Plan | Price | Features |
|---|---|---|
| **Purpose Plan** | $9.99/month | Unlimited Likes, See Who Liked You, Read Receipts, Advanced Filters |
| **Covenant Plan** | $19.99/month | Everything in Purpose + Priority Visibility, Unlimited Messaging, Ad-Free |
| **Premium** | $49.99/6mo | Everything in Covenant + Profile Boost, Unlimited Rewinds, Super Likes |
| **Covenant Elite** | $70.99/year | Everything in Premium + Priority Support, Early Access, Boosted Visibility |

- Powered by **RevenueCat** for cross-platform subscription management
- **Restore Purchases** support
- Confirmation bottom sheet before purchase

### ⚙️ Settings & Preferences

- **Notification Toggles**: New match, new message, new prayer
- **Privacy Controls**: Show age, show location, show online status
- **Date-Ready Mode**: Toggle to indicate availability
- **Block List** — view and unblock users
- **Report User** — submit reports with image attachments
- **Community Guidelines**, **Privacy Policy**, **Terms of Service**, **Help & Information**

### 🔔 Notifications

- In-app notification feed for matches, messages, and prayer activity
- Typed notifications (notification_type) with contextual data

---

## 🏗️ Architecture

The app follows **Clean Architecture** with three distinct layers per feature module:

```
lib/features/{feature}/
├── presentation/         # UI layer
│   ├── screens/          # Full-screen widgets
│   ├── widgets/          # Reusable UI components
│   └── provider/         # State management (ChangeNotifier)
├── domain/               # Business logic
│   └── repository.dart   # Abstract repository interface
└── data/                 # Data layer
    ├── model/            # Data models (DTOs, JSON serialization)
    └── repository/       # Repository implementation
```

### Pattern: Repository Pattern + Either (Functional Error Handling)

```dart
// Abstract repository — domain layer
abstract class AuthRepository {
  Future<Either<Failure, LoginResponse>> signIn(String email, String password);
}

// Concrete implementation — data layer
class AuthRepositoryImpl implements AuthRepository {
  Future<Either<Failure, LoginResponse>> signIn(String email, String password) async {
    try {
      final response = await _apiService.post(endPoint: "auth/sign-in/", ...);
      if (response.statusCode == 200) {
        return Right(LoginResponse.fromJson(response.data));
      }
      return Left(Failure(response.statusCode!, response.data["message"]));
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }
}
```

### State Management: Provider + ChangeNotifier

```dart
class HomeProvider extends ChangeNotifier {
  final HomeRepository homeRepository;

  bool _profileCardLoading = false;
  List<ProfileCardModel> _profileCardModel = [];

  Future<void> getProfileCard() async {
    _profileCardLoading = true;
    notifyListeners();
    // ... fetch and update state
  }
}
```

### Dependency Injection: GetIt (Service Locator)

All services, repositories, and providers are registered in `lib/service_locator.dart` using **GetIt** with appropriate lifetimes (`registerLazySingleton`, `registerFactory`).

---

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point, Provider setup
├── routes.dart                        # GoRouter configuration (all routes)
├── service_locator.dart               # GetIt dependency injection
├── utils.dart                         # Library barrel file for utilities
│
├── core/
│   ├── constants/
│   │   ├── app_colors.dart            # Design system colors
│   │   ├── credential.dart            # API keys, endpoints, RevenueCat config
│   │   └── string_constant.dart       # Error message constants
│   ├── network/
│   │   ├── api_service.dart           # Dio HTTP client (GET, POST, PUT, DELETE, uploads)
│   │   ├── dio_factory.dart           # Dio instance with interceptors
│   │   ├── error_handle.dart          # Unified error handling
│   │   ├── failure.dart               # Failure class for Either pattern
│   │   └── network_info.dart          # Internet connectivity check
│   └── app/
│       └── app_prefs.dart             # SharedPreferences wrapper (token storage)
│
├── features/
│   ├── auth/                          # Authentication module
│   ├── home/                          # Home feed (swipe cards)
│   ├── match/                         # Matching system
│   ├── prayer/                        # Prayer community feature
│   ├── message/                       # Real-time messaging
│   ├── subscription/                  # RevenueCat subscription
│   ├── splash/                        # Splash screen / app init
│   └── home_navigator.dart           # Main bottom navigation shell
│
├── widgets/
│   ├── primary_button.dart            # Primary CTA button
│   ├── secondary_button.dart          # Secondary/outline button
│   ├── primary_app_bar.dart           # Custom app bar
│   ├── bottom_nav.dart                # Bottom navigation bar
│   ├── input_field_v_one.dart         # Text input (v1)
│   ├── input_field_v_two.dart         # Text input (v2)
│   ├── custom_dropdown.dart           # Dropdown selector
│   ├── date_picker.dart               # Date picker
│   ├── google_map.dart                # Google Maps widget
│   ├── video_player_widget.dart       # Video player
│   ├── audio_player.dart              # Audio player
│   ├── image_uploader_v_one.dart      # Image upload picker
│   ├── heart_beat_animation.dart      # Heart animation
│   ├── bouncing_three_dot.dart        # Loading indicator
│   ├── icon_button.dart               # Icon button
│   ├── primary_filter.dart            # Filter UI
│   ├── tab_options_v_1.dart           # Tab options widget
│   └── bouncing_three_dot.dart        # Animated loading dots
│
├── utils/
│   ├── validate.dart                  # Validation helpers
│   ├── image_picker.dart              # Image selection + cropping
│   ├── video_picker.dart              # Video selection
│   ├── audio_picker.dart              # Audio selection
│   ├── image_viewer.dart              # Photo view gallery
│   ├── pretty_date.dart               # Date formatting
│   ├── short_name.dart                # Name abbreviation
│   ├── custom_toast.dart              # Toast notifications
│   ├── rich_text.dart                 # Rich text helpers
│   ├── number_magnitude.dart          # Number formatting
│   ├── simple_text_updater.dart       # Text editing utilities
│   ├── custom_http.dart               # HTTP utility functions
│   ├── report_widget.dart             # Report dialog UI
│   ├── check_for_internet.dart        # Connectivity check
│   └── data_types/                    # Extension methods (String, int, double)
│
└── view/
    ├── welcome_screen.dart            # Welcome/onboarding screen
    └── auth/auth_chose.dart           # Sign In / Sign Up choice screen
```

---

## 🔧 Tech Stack

| Category | Technology |
|---|---|
| **Framework** | Flutter (Dart) |
| **Architecture** | Clean Architecture (Presentation / Domain / Data) |
| **State Management** | Provider + ChangeNotifier |
| **Dependency Injection** | GetIt |
| **Navigation** | GoRouter |
| **Networking** | Dio, http |
| **Real-Time** | WebSocket (web_socket_channel) |
| **Error Handling** | dartz (Either / Failure) |
| **Auth** | JWT (access + refresh tokens) |
| **Subscriptions** | RevenueCat (purchases_flutter) |
| **Local Storage** | SharedPreferences |
| **Maps** | Google Maps (google_maps_flutter) |
| **Images** | image_picker, image_cropper, cached_network_image, photo_view |
| **Video** | video_player |
| **Audio** | audioplayers |
| **UI Utilities** | flutter_screenutil, flutter_svg, flutter_spinkit |
| **Swipe Cards** | flutter_card_swiper |
| **Pull to Refresh** | liquid_pull_to_refresh |
| **Analytics / Logging** | pretty_dio_logger |

---

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK**: `^3.29.0` (Dart `^3.9.0`)
- **Android Studio** or **Xcode** (for platform builds)
- **Google Maps API Key** (Android & iOS)
- **RevenueCat Account** (for subscription management)
- **Backend API** — the app communicates with `https://api.covenantheartsdating.com/`

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/Alpha-Bytes-Department/christian_dating.git
cd christian_dating

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

### Configuration

#### 1. API Configuration (`lib/core/constants/credential.dart`)

```dart
class AppCredentials {
  static const String domain = 'https://api.covenantheartsdating.com/api/';
  static const String ws = 'wss://api.covenantheartsdating.com/';
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userID = 'user_id';
}
```

#### 2. RevenueCat Configuration (`lib/core/constants/credential.dart`)

```dart
class RevenueCatConfig {
  static const String appKey = 'your_revenuecat_app_key';
  static const String entitlementIdentifier = 'Covenant Hearts Dating Pro';
}
```

> **Note:** The API domain, WebSocket URL, and RevenueCat keys in the codebase are production values. For development, update these to your local/staging environment.

#### 3. Google Maps

Ensure your `AndroidManifest.xml` and iOS `AppDelegate.swift` have the required Google Maps API key configured.

---

## 🗺️ Routing

The app uses **GoRouter** with the following route structure defined in `lib/routes.dart`:

| Route Path | Screen | Description |
|---|---|---|
| `/` | SplashScreen | App initialization, auth check |
| `/welcome` | WelcomeScreen | Onboarding welcome |
| `/auth-chose` | AuthChoseScreen | Sign In / Sign Up choice |
| `/auth/sign-up` | SignUpScreen | Registration |
| `/auth/sign-up-verification` | — | OTP verification (post-signup) |
| `/auth/sign-in` | SignInScreen | Login |
| `/auth/forgot-password/enter-email` | EnterEmail | Forgot password step 1 |
| `/auth/forgot-password/enter-code` | EnterCode | Forgot password step 2 |
| `/auth/forgot-password/reset-password` | ResetPassword | Forgot password step 3 |
| `/auth/verify-user` | VerifyUserScreen | User verification |
| `/auth/question` | QuestionScreen | Pre-date questions |
| `/auth/upload-photos` | UploadPhotosScreen | Profile photo upload |
| `/auth/complete-profile` | CompleteProfileScreen | Profile details form |
| `/auth/complete-preference` | CompletePreferenceScreen | Matching preferences |
| `/home` | HomeNavigator | Main app (tabs) |
| `/profileDetails` | ProfileDetails | Detailed profile view |
| `/create-prayers` | CreatePrayer | New prayer request |
| `/prayer-list` | PrayerList | Prayer participants list |
| `/edit-profile` | EditProfileScreen | Edit user profile |
| `/subscription` | SubscriptionScreen | Subscription plans |
| `/settings` | SettingsScreen | App settings |
| `/blocked-list` | BlockListScreen | Blocked users |
| `/report` | ReportScreen | Report a user |
| `/change-password` | ChangePasswordScreen | Change password |
| `/notifications` | NotificationScreen | In-app notifications |
| `/community-guideline` | CommunityGuideline | Community rules |
| `/privacy-policy` | PrivacyPolicyScreen | Privacy policy |
| `/terms-services` | TermsConditionScreen | Terms of service |
| `/upload-profile-picture` | UploadProfilePictureScreen | Upload new photo |
| `/match_profile_details` | MatchProfileDetails | Matched user details |
| `/notification-settings` | NotificationsSettingsScreen | Notification preferences |
| `/privacy-settings` | PrivacySettingsScreen | Privacy preferences |
| `/help-information` | HelpAndInformation | Help & support |

---

## 📡 API Integration

### HTTP Client

The app uses **Dio** with the following interceptor stack:

1. **Connectivity Interceptor** — checks internet access before requests
2. **Auth Interceptor** — attaches Bearer JWT token for authenticated requests
3. **Pretty Dio Logger** — request/response logging in debug mode
4. **Dio Refresh** (commented out) — automatic token refresh on 401

### API Service Methods

```dart
class ApiService {
  Future<Response> get({required String endPoint, bool requiresToken});
  Future<Response> post({required String endPoint, dynamic data, bool requiresToken});
  Future<Response> put({required String endPoint, dynamic data, bool requiresToken});
  Future<Response> delete({required String endPoint, bool requiresToken});
  Future<Response> uploadSingleImage({Uint8List imageByte, String fieldName});
  Future<Response> uploadMultipleImages({List<File> imageFile, String fieldName});
  Future<Response> submitCompleteProfile({CompleteProfileModel profile});
}
```

### Key API Endpoints

| Module | Endpoint | Method | Description |
|---|---|---|---|
| **Auth** | `auth/sign-up/` | POST | Create account |
| **Auth** | `auth/sign-in/` | POST | Login, returns JWT |
| **Auth** | `auth/forgot-password/` | POST | Request password reset |
| **Auth** | `auth/verify-reset-code/` | POST | Verify OTP |
| **Auth** | `auth/reset-password/` | POST | Set new password |
| **Auth** | `auth/change-password/` | POST | Authenticated password change |
| **Profile** | `user/retrieve-profile/` | GET | Get user profile |
| **Profile** | `user/complete-profile/` | POST | Multi-part profile submission |
| **Profile** | `user/update-profile/` | POST | Update profile fields |
| **Profile** | `user/upload-profile-photo/` | POST | Upload single photo |
| **Profile** | `user/update-settings/` | POST | Toggle notification/privacy settings |
| **Match** | `match/profiles/` | GET | Feed of swipeable profiles |
| **Match** | `match/send-request/` | POST | Like / send match request |
| **Match** | `match/unlike-user/{id}/` | POST | Dislike / pass |
| **Match** | `match/list/` | GET | Get matched users |
| **Match** | `match/likes/` | GET | Get incoming like requests |
| **Match** | `match/accept-request/{id}/` | PUT | Accept a like request |
| **Prayer** | `prayer/feed/` | GET | Prayer request feed |
| **Prayer** | `prayer/send-prayer/` | POST | Pray for a request |
| **Prayer** | `prayer/list-create-prayer/` | GET/POST | List/create user's prayers |
| **Prayer** | `prayer/received/{id}/` | GET | Who prayed for a request |
| **Chat** | `chat/inbox/` | GET | Get inbox list |
| **Chat** | `chat/messages/{inboxId}/` | GET | Get conversation messages |
| **Chat** | `chat/block/{id}/` | PUT | Block a chat |
| **Chat** | `chat/unblock/{id}/` | DELETE | Unblock a chat |
| **Chat** | `chat/blocklist/` | GET | Get blocked users |
| **Scripture** | `scripture/get-verses/` | GET | Search Bible verses |
| **Site** | `site/terms-and-conditions/` | GET | Get legal content |
| **Site** | `site/submit-report/` | POST | Report a user |
| **Notifications** | `notification/list/` | GET | Get notifications |
| **Ads** | `administration/ad/fetch/` | GET | Get banner advertisement |

---

## 🔐 Authentication Flow

```
Splash Screen
    │
    ├── Has stored JWT tokens?
    │   ├── Yes → Validate with retrieveProfile()
    │   │         ├── Success → Check subscription → Navigate to Home
    │   │         └── Failure → Navigate to Sign In
    │   └── No → Navigate to Sign In
    │
    Sign In Screen
    │
    ├── Sign In → POST auth/sign-in/
    │   ├── Success → Save tokens → Connect WebSocket → Home
    │   └── Failure → Show error
    │
    └── Forgot Password → Email → OTP → Reset
    Sign Up Screen
    │
    ├── POST auth/sign-up/ → Get user_id
    ├── Upload Photos (up to 6)
    ├── Complete Profile (bio, hobbies, faith, etc.)
    ├── Answer Pre-Date Questions
    ├── Upload Verification Photo
    └── POST user/complete-profile/ (multi-part form data)
```

### Token Management

- **Access Token** — attached to all authenticated API requests via Dio interceptor
- **Refresh Token** — stored for potential automatic token refresh (via `dio_refresh`)
- **Token Storage** — `SharedPreferencesWithCache` with allowlist for security

---

## 💬 Real-Time Messaging

The messaging system uses **WebSocket** for real-time communication.

### WebSocket Connection (`lib/features/message/socket_service.dart`)

```dart
class SocketService {
  void connect(String token) {
    final uri = Uri.parse('wss://api.covenantheartsdating.com/ws/chat/socket/?token=$token');
    _channel = WebSocketChannel.connect(uri);
  }

  void sendMessage(String text, int inboxId, String type);
  void sendEvent(String type, String inboxID);   // join.chat, leave.chat
  void disconnect();
}
```

### Message Flow

1. User opens a conversation → `join.chat` event sent
2. Messages fetched via REST API (`chat/messages/{inboxId}/`)
3. New messages arrive in real-time via WebSocket (`chat.message` type)
4. User leaves conversation → `leave.chat` event sent, listener cancelled

### Scripture Sharing

Users can browse and share Bible verses within conversations. Verses are fetched via `scripture/get-verses/?key={search_term}`.

---

## 💳 Subscriptions

Subscription management is handled through **RevenueCat**.

### Provider (`lib/features/subscription/subscription_provider.dart`)

```dart
class SubscriptionProvider extends ChangeNotifier {
  Future<void> fetchOfferings();              // Load available packages
  Future<bool> purchasePackage(Package pkg);  // Purchase a subscription
  Future<bool> restorePurchases();            // Restore previous purchases
  Future<void> checkSubscriptionStatus();     // Check active subscription
}
```

### Tiered Plans

1. **Purpose Plan** ($9.99/month) — Unlimited Likes, See Who Liked You, Read Receipts, Advanced Filters
2. **Covenant Plan** ($19.99/month) — Everything in Purpose + Priority Visibility, Unlimited Messaging, Ad-Free
3. **Premium** ($49.99/6 months) — Everything in Covenant + Profile Boost, Unlimited Rewinds, Super Likes (5/day)
4. **Covenant Elite** ($70.99/year) — Everything in Premium + Priority Support, Early Access, Boosted Visibility

### UI Flow

- Subscription screen displays horizontally scrollable plan cards
- "Active Plan" badge on current subscription
- Bottom sheet confirmation before purchase
- Snackbar feedback for success/error states
- Restore Purchases link

---

## 🎨 Theming & Design

### Color Palette (`lib/core/constants/app_colors.dart`)

```dart
static const Color primary = Color(0xFFAB8AF7);     // Purple — brand primary
static const Color surface = Color(0xFFF6FBFC);     // Light teal — background
static const Color text = Color(0xFF1e1e1e);         // Dark — primary text
static const Color hintText = Color(0xFF8B8A8A);     // Gray — secondary text
static const Color containerBg = Color(0xFFFFFFFF);  // White — card backgrounds
static const Color border = Color(0xFFC9C9C9);       // Light gray — borders
```

### Typography

- **Font Family:** Poppins (all weights from Thin 100 to Black 900)
- **Responsive Sizing:** `flutter_screenutil` for adaptive dimensions

### Assets

| Directory | Contents |
|---|---|
| `assets/fonts/poppins/` | Poppins font family (9 weights) |
| `assets/images/` | App images (logo, splash background, icons) |
| `assets/images/welcome_screen/` | Welcome screen illustrations |
| `assets/icons/` | SVG icons (logo, crown, bottom nav icons) |
| `assets/icons/bottom_nav/` | Bottom navigation bar icons |
| `assets/audios/` | Audio files |
| `assets/country/` | Country JSON data |

---

## 📦 Dependencies

### Core

| Package | Purpose |
|---|---|
| `flutter` | UI framework |
| `provider` | State management (ChangeNotifier) |
| `go_router` | Declarative routing |
| `get_it` | Service locator / DI |
| `dartz` | Functional error handling (Either) |
| `dio` | HTTP client |
| `dio_refresh` | Automatic token refresh |

### UI & Widgets

| Package | Purpose |
|---|---|
| `flutter_screenutil` | Responsive dimensions |
| `flutter_svg` | SVG rendering |
| `cached_network_image` | Network image caching |
| `flutter_card_swiper` | Tinder-style swipe cards |
| `photo_view` | Image pinch-to-zoom gallery |
| `smooth_page_indicator` | Page indicators |
| `liquid_pull_to_refresh` | Pull-to-refresh animation |
| `flutter_spinkit` | Loading animations |
| `flutter_otp_text_field` | OTP input field |
| `dotted_border` | Dotted border widget |
| `load_switch` | Animated loading states |
| `flutter_credit_card` | Credit card UI |

### Media

| Package | Purpose |
|---|---|
| `image_picker` | Camera/gallery image selection |
| `image_cropper` | Image cropping |
| `flutter_image_compress` | Image compression |
| `video_player` | Video playback |
| `audioplayers` | Audio playback |
| `camera` | Camera access |

### Platform Integration

| Package | Purpose |
|---|---|
| `google_maps_flutter` | Google Maps |
| `geolocator` | Device location |
| `permission_handler` | Runtime permissions |
| `purchases_flutter` | RevenueCat subscriptions |
| `shared_preferences` | Local key-value storage |
| `connectivity_plus` | Network connectivity |
| `url_launcher` | Open external URLs |
| `share_plus` | Share sheet |
| `flutter_webrtc` | WebRTC (future video calls) |
| `web_socket_channel` | WebSocket real-time messaging |
| `flutter_html` | HTML content rendering |
| `media_store_plus` | Media store access |
| `wechat_assets_picker` | Asset picker |
| `path_provider` | File system paths |

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Coding Standards

- Adhere to existing code style and architecture patterns
- Follow **Clean Architecture** principles (presentation → domain → data)
- Use **Either** (dartz) for error handling in repositories
- Register dependencies in `service_locator.dart`
- Use **Provider** with `ChangeNotifier` for state management

---

## 📄 License

This project is **private** and not published to `pub.dev`.

---

<br/>
<div align="center">
  <strong>Covenant Hearts Dating</strong> — <em>Where hearts meet in covenant, not convenience.</em>
  <br/><br/>
  Built with ❤️ and Flutter
   <br/><br/>
   Built by  SHOUGOT MOLLIK 
</div>
<br/>
