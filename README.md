# CampusOn 2.0 — Your Campus, Online.

> **Tagline:** Your Campus, Online.  
> **Category:** Intelligent Campus Coordination & Resource Exchange Platform  
> **Stack:** Flutter 3.50 • Dart 3.14 • Serverpod 4.2 • PostgreSQL • Riverpod • GoRouter • Gemini AI (with deterministic fallback)

---

## 1. Product Overview

College students frequently need resources, information, assistance, and second-hand items from peers—scientific calculators before an exam, chargers, lab gear, hostel furniture, or lost ID cards—but these needs are scattered across disconnected WhatsApp groups and social media. Urgent requests get buried, and available resources go undiscovered.

**CampusOn 2.0** solves this through a **verified, campus-isolated network** that understands natural-language student requests, discovers eligible campus offers, ranks them with a transparent weighted matching engine, notifies relevant students in real time, opens a 1:1 chat upon acceptance, and tracks fulfillment.

### Core Product Workflow
**Create Request → Understand Request → Find Matches → Notify → Connect → Resolve**

---

## 2. Architecture

```mermaid
flowchart LR
  subgraph Flutter["Flutter App (campuson_flutter)"]
    UI["Feature Screens (GoRouter + Riverpod)"]
    Client["Generated Serverpod Client"]
  end

  subgraph Serverpod["Serverpod 4.2 Backend (campuson_server)"]
    Auth["Email IDP + AuthGuard (Campus Isolation)"]
    Parser["RequestParserService (Gemini + Deterministic NLP)"]
    Matcher["Smart Campus MatchingEngine (40/20/15/15/10)"]
    Streams["RealtimeHub (Serverpod Streams)"]
    Expire["ExpirationFutureCall + ExpirationService"]
    Storage["Serverpod Cloud Storage (Public/Private)"]
  end

  DB[("PostgreSQL (Serverpod ORM)")]

  UI --> Client
  Client <-->|"Typed RPC + WebSocket Streams"| Serverpod
  Serverpod <--> DB
```

---

## 3. Smart Campus Matching Engine (How Scoring Works)

Every candidate offer in the **same verified campus** (excluding the requester's own offers) is filtered for intent and availability compatibility, then scored from **0–100%** using transparent configurable weights:

| Factor | Weight | How It Is Computed |
|---|---:|---|
| **Item Relevance** | **40%** | Exact title/phrase match, normalized token overlap, and campus synonym expansion (`calc`↔`calculator`, `chair`↔`seating`, `typec`↔`charger`, etc.). |
| **Intent Compatibility** | **20%** | `borrow` ↔ `lend`/`giveAway`, `buy` ↔ `sell`/`giveAway`, `findResource` ↔ `lend`/`giveAway`/`sell`. Incompatible pairs (e.g. `sell` for pure `borrow`) are excluded. |
| **Category Relevance** | **15%** | Exact category match (1.0), related categories such as `academicEquipment` ↔ `electronics` (0.5), or other (0.1). |
| **Location Relevance** | **15%** | Exact campus location match (e.g. `Mechanical Block`), partial block overlap, or same-campus baseline. |
| **Availability & Deadline** | **10%** | Verifies `offer.availableFrom <= request.requiredBy` and return window compatibility. |

### AI Integration & Deterministic Fallback
- **Gemini AI (`gemini-2.5-flash`):** Used **only** in `RequestParserService` when `GEMINI_API_KEY` (or `passwords.yaml` `geminiApiKey`) is configured, using structured JSON schema output with an 8-second timeout.
- **Deterministic Fallback:** If Gemini is unconfigured, offline, or times out, `RequestParserService.parseDeterministically` extracts item, intent, category, campus location, urgency, and deadlines using rule-based NLP. The entire matching, messaging, and fulfillment workflow works **100% without an external AI key**.

---

## 4. Database Schema (PostgreSQL via Serverpod ORM)

- `campus`: Institutional communities, approved email domains (`.edu`, `.edu.in`, `.ac.in`), and known campus locations.
- `student_profile`: Linked to Serverpod `authUserId`, campus, department, year, completed exchanges.
- `campus_membership`: Verified `(studentId, campusId)` membership and verified domain.
- `campus_request`: Time-sensitive Flash Requests with server-authoritative `expiresAt` and `RequestStatus` lifecycle.
- `marketplace_offer`: Sell, Lend, and Give Away listings participating in Smart Matching.
- `campus_match`: Unique `(requestId, offerId)` match records with normalized `score`, `matchReasons`, and `MatchStatus`.
- `conversation`, `conversation_member`, `message`: Duplicate-free 1:1 conversations, per-user unread counts, and persistent messages.
- `campus_notification`: Persistent in-app notifications for matches, acceptances, messages, expirations, and fulfillment.
- `lost_found_post`: Lost & Found reports with cross-matching.

---

## 5. Local Setup & Exact Commands

### Prerequisites
- Flutter SDK (`3.50+`) & Dart SDK (`3.14+`)
- Serverpod CLI (`4.2.0`):
  ```powershell
  dart pub global activate serverpod_cli
  ```

### 1. Install Dependencies & Generate Code
```powershell
cd campuson_server
dart pub get
serverpod generate
```

### 2. Apply Database Migrations
`config/development.yaml` and `config/test.yaml` are preconfigured to use Serverpod's embedded PostgreSQL (`dataPath`), requiring no external Docker setup for local development.
```powershell
cd campuson_server
serverpod create-migration
```

### 3. Configure Optional Gemini AI Key (Backend-Only)
Add `geminiApiKey` to `campuson_server/config/passwords.yaml` (never commit secrets) or set `GEMINI_API_KEY` in the server environment.

### 4. Start the Backend Server
```powershell
cd campuson_server
serverpod start
```

### 5. Run the Flutter App
```powershell
cd campuson_flutter
flutter pub get
flutter run
```

### 6. Run Tests & Static Analysis
```powershell
# Server static analysis & unit tests
cd campuson_server
dart analyze
dart test test/unit/matching_and_parser_test.dart

# Serverpod integration tests (requires embedded PostgreSQL binary)
dart test test/integration/campuson_workflow_test.dart

# Flutter static analysis & widget tests
cd ../campuson_flutter
flutter analyze
flutter test
```

### 7. Build Android APK
```powershell
cd campuson_flutter
flutter build apk --release --dart-define=SERVER_URL=https://your-serverpod-cloud-url/
```

---

## 6. Serverpod Cloud Deployment

Serverpod 4.2.0 includes native Serverpod Cloud (`serverpod cloud` / `scloud`) support and `ServerpodCloudProvider` storage in `lib/server.dart`.

### Initial Cloud Launch
```powershell
cd campuson_server
serverpod cloud launch
```
This authenticates with Serverpod Cloud, provisions the production PostgreSQL database, syncs secrets, and deploys the server.

### Set Backend Secrets (Optional Gemini Key)
```powershell
serverpod cloud password set geminiApiKey "YOUR_GEMINI_API_KEY"
serverpod cloud deploy
```

> **Note:** Cloud deployment requires an authenticated Serverpod Cloud account (`serverpod cloud launch` opens browser OAuth). All server configuration, `ServerpodCloudEmailIdpConfig`, and `ServerpodCloudProvider` storage are wired and ready.

---

## 7. Hackathon Demo Walkthrough (3–5 Minutes)

**Demo Accounts (IIT Delhi — `iitd.ac.in`):**
- **Student A (Requester):** `arjun@iitd.ac.in`
- **Student B (Offer Owner):** `priya@iitd.ac.in`

1. Tap **Initialize Demo Campus Data** on Onboarding (or call `seed.seedDemoData`), creating **IIT Delhi** and **MIT** campuses, 18 student profiles, and active listings (including Priya's *Casio fx-991EX Scientific Calculator*).
2. Sign in as **Student A (`arjun@iitd.ac.in`)** and verify IIT Delhi membership.
3. Tap **New Flash Request** and enter:  
   `"Need a scientific calculator near the Mechanical Block in the next 30 minutes. Can return it by 4 PM."`
4. Tap **Understand Request** to show structured extraction (Item, Borrow intent, Mechanical Block, 30m deadline), then **Publish & Find Smart Matches**.
5. View the **Smart Match** card linking Priya's calculator with a transparent score and reasons.
6. Switch to **Student B (`priya@iitd.ac.in`)** on a second device/emulator: see the real-time notification, open the match, and tap **Accept & Connect**.
7. Exchange real-time messages over Serverpod Streams.
8. On Student A's device, tap **Mark Fulfilled** — both request and offer statuses update in PostgreSQL and `completedExchanges` increments.

---

## 8. Hackathon Submission & 3-Minute Pitch Script

### Short Submission Description
**CampusOn 2.0** is an intelligent, real-time campus coordination platform built with Flutter and Serverpod 4. Instead of letting urgent student needs get buried in noisy chat groups, CampusOn parses natural-language requests, matches them against verified campus-only offers using a transparent weighted scoring engine, streams live notifications and 1:1 chats via Serverpod, and tracks fulfillment end-to-end.

### 3-Minute Presentation Script
- **0:00–0:35 (Problem):** "Every day on campus, students urgently need a calculator before an exam, a charger, or a lost ID card—and those requests die in 500-message WhatsApp groups. CampusOn turns scattered campus needs into instant, verified connections."
- **0:35–1:45 (Live Demo):** Show Student A typing a natural-language request -> AI/NLP review -> publishing -> instant Smart Match against Student B's Casio calculator -> Student B receiving a live Serverpod notification -> accepting -> real-time chat -> Student A marking fulfilled.
- **1:45–2:30 (Architecture):** Highlight Flutter + Riverpod + GoRouter frontend, Serverpod 4.2 + PostgreSQL backend, strict campus-domain isolation (`iitd.ac.in` vs `mit.edu`), transparent 40/20/15/15/10 matching weights, and deterministic fallback so the app works even without an AI key.
- **2:30–3:00 (Closing):** Summarize Lost & Found matching, Marketplace, and Campus Directory, and close with: *"CampusOn: Your Campus, Online."*
