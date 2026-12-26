<div align="center">

# ⚡ CampusOn 2.0

### **Your Campus, Online.**

*An intelligent, real-time, campus-isolated coordination & resource exchange platform.*

<p>
  <img src="https://img.shields.io/badge/Flutter-3.50-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter 3.50" />
  <img src="https://img.shields.io/badge/Dart-3.14-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart 3.14" />
  <img src="https://img.shields.io/badge/Serverpod-4.2-4F46E5?style=for-the-badge&logo=dart&logoColor=white" alt="Serverpod 4.2" />
  <img src="https://img.shields.io/badge/PostgreSQL-Serverpod_ORM-336791?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL" />
</p>

<p>
  <img src="https://img.shields.io/badge/State-Riverpod-059669?style=flat-square" alt="Riverpod" />
  <img src="https://img.shields.io/badge/Routing-GoRouter-4F46E5?style=flat-square" alt="GoRouter" />
  <img src="https://img.shields.io/badge/AI-Gemini_2.5_Flash_%2B_NLP_Fallback-EA580C?style=flat-square&logo=googlegemini&logoColor=white" alt="Gemini AI" />
  <img src="https://img.shields.io/badge/Realtime-Serverpod_Streams-0EA5E9?style=flat-square" alt="Serverpod Streams" />
  <img src="https://img.shields.io/badge/Cloud-Serverpod_Cloud_Live-10B981?style=flat-square" alt="Serverpod Cloud Live" />
</p>

<p>
  <a href="https://campuson-live-2026.serverpod.space/">🌐 <strong>Live Web App</strong></a>
  &nbsp;•&nbsp;
  <a href="https://campuson-live-2026.api.serverpod.space/">🔌 <strong>Cloud API</strong></a>
  &nbsp;•&nbsp;
  <a href="#-smart-campus-matching-engine">🧠 <strong>Matching Engine</strong></a>
  &nbsp;•&nbsp;
  <a href="#-local-setup--commands">🛠️ <strong>Local Setup</strong></a>
  &nbsp;•&nbsp;
  <a href="#-hackathon-demo-walkthrough">🎬 <strong>Demo Walkthrough</strong></a>
</p>

</div>

---

## 🎯 Problem & Solution

> **The Problem:** College students urgently need calculators before exams, lab gear, chargers, hostel furniture, or help finding lost ID cards—but requests get buried in 500-message WhatsApp groups and disconnected social feeds.

> **The Solution:** **CampusOn 2.0** turns scattered campus needs into verified, campus-isolated connections. Students describe what they need in plain English, and CampusOn parses the request, ranks eligible peer offers with transparent match reasons, streams live notifications, opens a 1:1 chat upon acceptance, and tracks fulfillment end-to-end.

### ✨ Core Product Loop

```
Create Request  ──▶  Understand Request  ──▶  Find Matches  ──▶  Notify  ──▶  Connect  ──▶  Resolve
```

---

## 🚀 Key Features

| Module | What It Does | Status |
|---|---|---|
| **🔐 Verified Campus Auth** | Serverpod Email IDP + explicit institutional domain mapping (`.edu`, `.ac.in`, `.edu.in`) and backend campus isolation. | ![P0](https://img.shields.io/badge/P0-Live-059669?style=flat-square) |
| **⚡ Flash Requests** | Time-sensitive requests with natural-language parsing, live countdown badges, and server-authoritative expiration. | ![P0](https://img.shields.io/badge/P0-Live-059669?style=flat-square) |
| **🧠 Smart Campus Matching** | Weighted scoring engine (`40 / 20 / 15 / 15 / 10`) with human-readable match reasons and atomic acceptance transactions. | ![P0](https://img.shields.io/badge/P0-Live-059669?style=flat-square) |
| **🛒 Campus Marketplace** | Sell, lend, or give away items with multi-column responsive grids, filters, image uploads, and auto-matching. | ![P0](https://img.shields.io/badge/P0-Live-059669?style=flat-square) |
| **💬 Real-Time Messaging** | Persistent 1:1 conversations, unread counts, and live Serverpod WebSocket streams (split-view on desktop). | ![P0](https://img.shields.io/badge/P0-Live-059669?style=flat-square) |
| **🔔 Persistent Notifications** | Live match alerts, acceptance, message, expiration, and fulfillment notifications with deep-linking. | ![P0](https://img.shields.io/badge/P0-Live-059669?style=flat-square) |
| **🔍 Lost & Found** | Lost & found item reports with automated cross-matching by keywords, campus location, and recency. | ![P1](https://img.shields.io/badge/P1-Live-4F46E5?style=flat-square) |
| **👥 Campus Directory & Profiles** | Searchable, campus-isolated student directory, verified badges, exchange counters, and profile editing. | ![P1](https://img.shields.io/badge/P1-Live-4F46E5?style=flat-square) |

---

## 🏗️ Architecture

```mermaid
flowchart LR
  subgraph Flutter["📱💻 Flutter Client (campuson_flutter)"]
    UI["Responsive Feature UI<br/>(Mobile Nav + Desktop Rail & Split View)"]
    State["Riverpod + GoRouter"]
    Client["Generated Serverpod Client"]
  end

  subgraph Serverpod["⚙️ Serverpod 4.2 Backend (campuson_server)"]
    Auth["Email IDP + AuthGuard<br/>(Strict Campus Isolation)"]
    Parser["RequestParserService<br/>(Gemini 2.5 Flash + Deterministic NLP)"]
    Matcher["MatchingEngine<br/>(40 / 20 / 15 / 15 / 10)"]
    Streams["RealtimeHub<br/>(Serverpod Streams)"]
    Expire["ExpirationFutureCall +<br/>ExpirationService"]
    Storage["Serverpod Cloud Storage<br/>(Public / Private)"]
  end

  DB[("🐘 PostgreSQL<br/>(Serverpod ORM)")]

  UI --> State --> Client
  Client <-->|"Typed RPC + WebSocket Streams"| Serverpod
  Serverpod <--> DB
```

---

## 🧠 Smart Campus Matching Engine

Every candidate offer in the **same verified campus** (excluding the requester's own offers) is filtered for intent and availability compatibility, then scored from **0–100%** using transparent weights—never a black-box AI number:

| Factor | Weight | How It Is Computed |
|---|---:|---|
| **Item Relevance** | ![40%](https://img.shields.io/badge/40%25-4F46E5?style=flat-square) | Exact title/phrase match, normalized token overlap, and campus synonym expansion (`calc` ↔ `calculator`, `chair` ↔ `seating`, `typec` ↔ `charger`). |
| **Intent Compatibility** | ![20%](https://img.shields.io/badge/20%25-059669?style=flat-square) | `borrow` ↔ `lend`/`giveAway`, `buy` ↔ `sell`/`giveAway`, `findResource` ↔ `lend`/`giveAway`/`sell`. Incompatible pairs are excluded. |
| **Category Relevance** | ![15%](https://img.shields.io/badge/15%25-0EA5E9?style=flat-square) | Exact category match (`1.0`), related categories like `academicEquipment` ↔ `electronics` (`0.5`), or baseline (`0.1`). |
| **Location Relevance** | ![15%](https://img.shields.io/badge/15%25-EA580C?style=flat-square) | Exact campus location match (e.g. `Mechanical Block`), partial block overlap, or same-campus baseline. |
| **Availability & Deadline** | ![10%](https://img.shields.io/badge/10%25-D97706?style=flat-square) | Verifies `offer.availableFrom <= request.requiredBy` and return window compatibility. |

### 🤖 AI Integration with Deterministic Fallback
- **Gemini (`gemini-2.5-flash`):** Used **only** in `RequestParserService` when `GEMINI_API_KEY` (or `passwords.yaml` `geminiApiKey`) is configured on the backend, using structured JSON schema output with an 8-second timeout.
- **Zero-Key Fallback:** If Gemini is unconfigured, offline, or times out, `RequestParserService.parseDeterministically` extracts item, intent, category, campus location, urgency, and deadlines using rule-based NLP. **All matching, messaging, and fulfillment workflows operate 100% without an external AI key.**

---

## 🗄️ Database Schema (PostgreSQL via Serverpod ORM)

| Table | Purpose |
|---|---|
| `campus` | Institutional communities, approved email domains (`.edu`, `.edu.in`, `.ac.in`), and campus locations. |
| `student_profile` | Linked to Serverpod `authUserId`, campus, department, year, bio, avatar, and `completedExchanges`. |
| `campus_membership` | Verified `(studentId, campusId)` membership and verified academic domain. |
| `campus_request` | Time-sensitive Flash Requests with server-authoritative `expiresAt` and `RequestStatus` lifecycle. |
| `marketplace_offer` | Sell, Lend, and Give Away listings participating in Smart Campus Matching. |
| `campus_match` | Unique `(requestId, offerId)` match records with normalized `score`, `matchReasons`, and `MatchStatus`. |
| `conversation` / `conversation_member` / `message` | Duplicate-free 1:1 conversations, per-user unread counts, and persistent messages. |
| `campus_notification` | Persistent in-app notifications for matches, acceptances, messages, expirations, and fulfillment. |
| `lost_found_post` | Lost & Found reports with cross-matching. |

---

## 🛠️ Local Setup & Commands

<details>
<summary><strong>Click to expand prerequisites, local run commands, tests, and Android APK build</strong></summary>

### Prerequisites
- **Flutter SDK** (`3.50+`) & **Dart SDK** (`3.14+`)
- **Serverpod CLI** (`4.2.0`):
  ```powershell
  dart pub global activate serverpod_cli
  ```

### 1. Generate Code & Create Migrations
```powershell
cd campuson_server
dart pub get
serverpod generate
serverpod create-migration
```

### 2. Configure Optional Gemini Key (Backend-Only)
Add `geminiApiKey` to `campuson_server/config/passwords.yaml` *(gitignored)* or set `GEMINI_API_KEY` in the server environment.

### 3. Start Backend & Flutter App
```powershell
# Terminal 1 — Serverpod (uses embedded PostgreSQL in development)
cd campuson_server
serverpod start

# Terminal 2 — Flutter App
cd campuson_flutter
flutter pub get
flutter run
```

### 4. Run Tests & Static Analysis
```powershell
# Server static analysis, unit tests & E2E integration tests
cd campuson_server
dart analyze
dart test test/unit/matching_and_parser_test.dart test/integration/campuson_workflow_test.dart

# Flutter static analysis & widget/responsive tests
cd ../campuson_flutter
flutter analyze
flutter test
```

### 5. Build Android APK
```powershell
cd campuson_flutter
flutter build apk --release --dart-define=SERVER_URL=https://campuson-live-2026.api.serverpod.space/
```

</details>

---

## ☁️ Serverpod Cloud Deployment

| Endpoint | Live URL |
|---|---|
| **Flutter Web App** | https://campuson-live-2026.serverpod.space/ |
| **Serverpod API** | https://campuson-live-2026.api.serverpod.space/ |
| **Serverpod Insights** | https://campuson-live-2026.insights.serverpod.space/ |

```powershell
# Build Flutter web bundle into campuson_server/web/app and deploy
cd campuson_server
serverpod run flutter_build
scloud deploy campuson-live-2026

# Optional: set Gemini API secret on Cloud
scloud password set geminiApiKey "YOUR_GEMINI_API_KEY" --project=campuson-live-2026
```

---

## 🎬 Hackathon Demo Walkthrough

**Demo Accounts (IIT Delhi — `iitd.ac.in`):**
- **Student A (Requester):** `arjun@iitd.ac.in`
- **Student B (Offer Owner):** `priya@iitd.ac.in`

1. Tap **Initialize Demo Campus Data** on Onboarding (seeds **IIT Delhi** & **MIT**, 18 student profiles, offers, requests, and Lost & Found reports).
2. Sign in as **Student A (`arjun@iitd.ac.in`)** and verify IIT Delhi membership.
3. Tap **New Flash Request** and enter:  
   `"Need a scientific calculator near the Mechanical Block in the next 30 minutes. Can return it by 4 PM."`
4. Tap **Understand Request** to review structured extraction, then **Publish & Find Smart Matches**.
5. View the **Smart Match** card linking Priya's *Casio fx-991EX Scientific Calculator* with transparent reasons.
6. Open **Student B (`priya@iitd.ac.in`)** on a second device/browser: view the real-time notification and tap **Accept & Connect**.
7. Exchange live messages over Serverpod Streams.
8. On Student A's device, tap **Mark Fulfilled** — request and offer statuses update in PostgreSQL and `completedExchanges` increments.

<details>
<summary><strong>🎤 3-Minute Hackathon Pitch Script</strong></summary>

- **0:00–0:35 (Problem):** "Every day on campus, students urgently need a calculator before an exam, a charger, or a lost ID card—and those requests die in 500-message WhatsApp groups. CampusOn turns scattered campus needs into instant, verified connections."
- **0:35–1:45 (Live Demo):** Show Student A typing a natural-language request -> AI/NLP review -> publishing -> instant Smart Match against Student B's Casio calculator -> Student B receiving a live Serverpod notification -> accepting -> real-time chat -> Student A marking fulfilled.
- **1:45–2:30 (Architecture):** Highlight Flutter + Riverpod + GoRouter responsive UI (mobile + desktop rail & split-view), Serverpod 4.2 + PostgreSQL backend, strict campus-domain isolation (`iitd.ac.in` vs `mit.edu`), transparent `40/20/15/15/10` matching weights, and deterministic fallback.
- **2:30–3:00 (Closing):** Summarize Lost & Found matching, Marketplace, and Campus Directory, and close with: *"CampusOn: Your Campus, Online."*

</details>
