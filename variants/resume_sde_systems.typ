#import "@preview/ats-friendly-resume:0.1.1": *

// =========================
// Custom Date Format
// =========================

#let custom-dates(start-date, end-date) = {
  if end-date == "" {
    start-date
  } else {
    [
      #start-date
      #h(2pt)
      #text(size: 7pt, weight: "bold")[-]
      #h(2pt)
      #end-date
    ]
  }
}

// =========================
// Personal Information
// =========================

#let name = "Shubham Agrawal"
#let email = "shubhamagrawal.code@gmail.com"
#let phone = "+91 8825388041"
#let linkedin = "linkedin.com/in/shubham-agrawal-dev"
#let github = "github.com/AgrShubham"

#show: resume.with(
  author: name,
  author-position: center,
  email: email,
  phone: phone,
  linkedin: linkedin,
  github: github,
  personal-info-position: center,
  color-enabled: false,
  text-color: "#000080",
  font: "lato",
  paper: "a4",
  author-font-size: 18pt,
  font-size: 8.7pt,
  lang: "en",
)

// ==========================================
// Full Justification & Layout Spacing Rules
// ==========================================

#set par(justify: true, leading: 0.52em)
#show list.item: set par(justify: true)
#set list(spacing: 4.8pt)

// =========================
// Education
// =========================

== Education

#edu(
  institution: "Institute of Engineering and Science, IPS Academy",
  location: "Indore, India",
  degree: "Bachelor of Technology in Computer Science & Engineering",
  dates: custom-dates("Sep 2021", "May 2025"),
)
- *Core Coursework*: Data Structures & Algorithms, Operating Systems, Computer Networks & Protocols, DBMS, OOP

// =========================
// Technical Skills
// =========================

== Technical Skills

- *Languages*: C, Java, Python, TypeScript, JavaScript, SQL
- *Systems & Networking*: UDP/TCP Socket Programming, Win32 API (user32.dll), SSE, WebSockets (Socket.IO), Network Protocols
- *Backend & Cloud*: Node.js, Express, Next.js 14, Prisma ORM, Flask, RESTful APIs, AWS (EC2, S3, IAM, VPC), Docker
- *Databases & Testing*: PostgreSQL, SQLite WAL, MySQL, MongoDB, Vitest, Jest, Supertest
- *Frontend & Mobile*: React 19, React Native (Expo), Vite 6, Tailwind CSS v4, Zod
- *Tools & Environments*: Linux / Bash, Git, GitHub, Android Studio, Postman

// =========================
// Featured Projects
// =========================

== Featured Systems & Software Projects

#project(
  name: "Remote Trackpad & Gamepad Pro — Turn Smartphone into PC Trackpad & Gamepad",
  dates: custom-dates("Sep 2026", "Present"),
  tech-used: "React Native | Python 3.11 | UDP | Win32 API",
  url: "github.com/AgrShubham/Remote-trackpad-app",
)
- Architected a sub-millisecond input ecosystem turning Android devices into a precision trackpad, 3-mode gamepad (Arc/Xbox/PS), and Gboard-ergonomic keyboard for Windows 10/11 and Android TV.
- Bypassed TCP head-of-line blocking by engineering an asynchronous UDP datagram pipeline over Port 5002, directly invoking Win32 SendInput (user32.dll) with *under 1ms execution latency*.
- Implemented real-time MediaProjection screen mirroring (540p--1080p) and CameraX 16:9 Virtual Webcam (pyvirtualcam) alongside an adaptive 0.1px deadband and natural velocity ballistics curve.
- Packaged host daemon as a standalone Windows tray executable via PyInstaller with silent boot support, eliminating third-party kernel driver requirements.

#project(
  name: "KioskDrop Enterprise — Smart-Locker ITAM, FinOps & Mobile Platform",
  dates: custom-dates("Oct 2026", "Nov 2026"),
  tech-used: "Next.js 14 | Expo SDK 58 | Prisma | PostgreSQL | SSE | Docker",
  url: "github.com/AgrShubham/kioskdrop-mobile",
)
- Eliminated race-condition locker double-bookings via conditional atomic Prisma reservations (updateMany with count === 1), verified under a *20-worker parallel concurrency test*.
- Prevented PIN timing side-channels and BadUSB intrusions with salted HMAC-SHA256 verification (crypto.timingSafeEqual), 5-attempt lockout (HTTP 423), foreign VID/PID quarantine (HTTP 409), and SHA-256 hash-chained CustodyLog.
- Built an integer-paise Indian Customs Duty Engine (44.40% BCD/SWS/IGST) with zero float drift and synchronized 12-bay SSE telemetry, backed by 39/39 Vitest and 24/24 Jest passing tests.

#project(
  name: "MiniLedger — Fintech Peer-to-Peer Loan Ledger & Mobile App",
  dates: custom-dates("Oct 2026", ""),
  tech-used: "Node.js 20 | Express | TypeScript | PostgreSQL 16 | Prisma | Expo | Zod",
  url: "github.com/AgrShubham/MiniLedger",
)
- Prevented floating-point rounding drift and timezone overdue bugs by storing balances in integer minor units (amountMinor), aggregating sums in SQL, and enforcing date-only PostgreSQL (\@db.Date) columns.
- Eliminated duplicate loan repayments with an atomic conditional updateMany state transition returning 409 Conflict (ALREADY_REPAID) and separating ownership errors (404 Not Found).
- Secured mobile authentication and receipt attachments via HMAC-SHA256 rate-limited OTP + JWT (expo-secure-store) and UUID-sanitized Multer uploads verified by Jest + Supertest.

// =========================
// Work Experience
// =========================

== Work Experience

#work(
  company: "Amnesea",
  role: "Frontend Web Development Intern",
  dates: custom-dates("May 2023", "Jul 2023"),
  location: "Remote",
)
- Developed 15+ modular React and Tailwind CSS components from UI mockups, building responsive web pages across mobile and desktop.
- Integrated backend RESTful API endpoints, handling asynchronous data fetching, loading states, and client-side error boundaries.
- Improved initial page-load performance by ~35% (audited via Google Lighthouse) through image asset compression and lazy-loading.
- Resolved cross-browser layout and CSS bugs; collaborated with senior developers via GitHub PR reviews and agile standups.

// =========================
// Achievements & Certifications
// =========================

== Achievements & Certifications

- *2nd Position (Runner-up)*: Udaan 2024 CSI (Computer Society of India) National Project Exhibition (#link("https://drive.google.com/file/d/1cZ3wzqKVKBZ4E6DQ4UGW1C-OBbarSnfJ/view?usp=sharing")[Certificate])
- *AWS Academy Graduate — Cloud Foundations* (#link("https://www.credly.com/go/1mNIxVxM")[Certificate])
- *AWS Academy Graduate — Machine Learning Foundations* (#link("https://www.credly.com/go/olUPF91W")[Certificate])
- *React.js Essential Training* — LinkedIn Learning (#link("https://www.linkedin.com/learning/certificates/Adr69Q9vQcdM1iv-WezQ_t6Jqg4c")[Certificate])
