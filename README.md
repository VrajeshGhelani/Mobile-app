## CareerCoach – Career Roadmap & Guidance App

CareerCoach is a Flutter app for students and fresh graduates (16–28) to pick a career path, follow a guided roadmap, build skills, and track progress – powered by Firebase Auth + Firestore and `provider`.

### Main Features
- **Auth & Onboarding**: Email/password login, registration, splash screen, and profile setup (name, age, education).
- **Career Domains**: Choose one of 5 paths – Software Developer, Data Scientist, Cybersecurity Analyst, UI/UX Designer, Cloud Engineer.
- **Roadmaps**: Step‑by‑step roadmap per domain with descriptions, skills, resources, and tips.
- **Progress & Milestones**: Mark steps complete, see progress %, circular/linear bars, and earn milestone badges.
- **Skills & Certifications**: Per-domain skills list plus recommended certifications (Coursera, Udemy, Google, etc.).
- **Dashboard**: Home screen after login with user name, selected career, progress summary, and quick access to Roadmap, Skills & Certs, and Progress.

### Code Structure (short)
- **`lib/main.dart`** – App entry, providers, theme, routes.
- **`lib/core/`** – `app_theme.dart` (Material 3 theme), `app_routes.dart` (named routes).
- **`lib/models/`** – `UserModel`, `CareerDomain`, `Roadmap`, `UserProgress`, `Milestone`.
- **`lib/services/firebase/`** – `auth_service.dart`, `firestore_service.dart`, `seed_service.dart`.
- **`lib/features/`**  
  - `authentication/` – splash, login, register, `AuthProvider`.  
  - `profile/` – setup, view, edit profile, `UserProvider`.  
  - `domain_selection/` – career selection, `CareerProvider`.  
  - `roadmap/` – roadmap detail screen and step timeline.  
  - `progress_tracking/` – progress screen, `ProgressProvider`.  
  - `skills/` – skills & certification recommendations, `SkillsProvider`.  
  - `home/` – main dashboard UI.  
- **`lib/widgets/`** – reusable cards and progress indicators.

### Setup & Run
1. **Requirements**
   - Flutter 3.2+  
   - Firebase project
2. **Firebase**
   - Create project in Firebase console.  
   - Add Android app (e.g. `com.example.career_coach`) and download `google-services.json` into `android/app/`.  
   - Enable **Email/Password** in Firebase Authentication.  
   - Create **Cloud Firestore** (in test mode first).  
3. **Install & run**
   ```bash
   flutter pub get
   flutter run
   ```

### Firestore Security (example rules)
Set Firestore rules so users can only read/write their own data:

```text
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }

    match /userProgress/{docId} {
      allow read, write: if request.auth != null
        && docId.startsWith(request.auth.uid + "_");
    }

    match /careerDomains/{id} {
      allow read: if true;
      allow write: if false;
    }

    match /roadmaps/{id} {
      allow read: if true;
      allow write: if false;
    }

    match /skillRecommendations/{id} {
      allow read: if true;
      allow write: if false;
    }
  }
}
```

This keeps public, read‑only content (domains/roadmaps/skill recommendations) open for reads, and locks profile/progress to the authenticated user.
