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
- *Coursework*: Data Structures & Algorithms, Operating Systems, Computer Networks, DBMS, OOP

// =========================
// Technical Skills
// =========================

== Technical Skills

- *Frontend*: React 19, Next.js 14, TypeScript, React Native (Expo), Tailwind CSS v4, Vite 6, HTML5 Canvas, Web Audio API
- *Languages*: TypeScript, JavaScript (ES6+), Python, Java, C, SQL
- *Backend & APIs*: Node.js, Express, Prisma ORM, RESTful APIs, SSE, WebSockets (Socket.IO), Flask, Zod
- *Databases & Cloud*: PostgreSQL, SQLite WAL, MongoDB, AWS (EC2, S3, IAM, VPC), Docker
- *Testing & Tools*: Vitest, Jest, Git, GitHub, Postman, Android Studio, Linux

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
- Developed 15+ modular React and Tailwind CSS components from UI mockups, building responsive, accessible web pages across mobile and desktop viewports.
- Integrated backend RESTful API endpoints, handling asynchronous data fetching, loading states, and graceful client-side error boundaries.
- Improved initial page-load performance by ~35% (audited via Google Lighthouse) through image asset compression, script deferral, and component lazy-loading.
- Resolved cross-browser layout and styling bugs across Chrome, Safari, and Firefox; collaborated with senior developers via GitHub pull request reviews and daily standups.

// =========================
// Featured Projects
// =========================

== Featured Web & Full-Stack Projects

#project(
  name: "KioskDrop Enterprise — Smart-Locker ITAM, FinOps & Mobile Platform",
  dates: custom-dates("Oct 2026", "Nov 2026"),
  tech-used: "Next.js 14 | Expo SDK 58 | TypeScript | Prisma | SSE | Docker",
  url: "github.com/AgrShubham/kioskdrop-mobile",
)
- Eliminated race-condition locker double-bookings by engineering conditional atomic Prisma reservations (updateMany with count === 1), verified under a *20-worker parallel concurrency test*.
- Secured hardware and audit workflows with salted HMAC-SHA256 PINs (crypto.timingSafeEqual), BadUSB quarantine (HTTP 409), SHA-256 hash-chained CustodyLog, and an integer-paise Indian Customs Duty Engine (44.40% BCD/SWS/IGST).
- Synchronized 12-bay telemetry across Next.js 14 dashboards and an Expo Android client (react-native-sse + Zod + SecureStore), backed by 39/39 Vitest backend tests and 24/24 Jest mobile tests.

#project(
  name: "Shree Mewa — Commercial Boutique & Gifting E-Commerce Store",
  dates: custom-dates("Sep 2026", "Present"),
  tech-used: "React 19 | TypeScript 5.8 | Tailwind CSS v4 | Vite 6 | Web Share API",
  url: "github.com/AgrShubham/ShreeMewa",
)
- Engineered and deployed a bespoke digital showroom for a premier dry fruits boutique, catering to corporate and luxury wedding gifting clients.
- Eliminated cart abandonment on high-ticket custom hampers (Rs. 25,000+) by architecting an automated WhatsApp concierge checkout funnel dynamically encoding custom configurations into deep-links.
- Built a client-side digital lookbook print engine with dedicated CSS \@media print stylesheets, React.lazy splitting, and Schema.org LocalBusiness JSON-LD SEO.

#project(
  name: "Remote Trackpad & Gamepad Pro — Turn Smartphone into PC Trackpad & Gamepad",
  dates: custom-dates("Sep 2026", "Present"),
  tech-used: "React Native | TypeScript | Python 3.11 | UDP Sockets | Win32 SendInput",
  url: "github.com/AgrShubham/Remote-trackpad-app",
)
- Engineered a cross-platform wireless peripheral app turning Android devices into a matte monochrome trackpad, 3-mode gamepad (Arc/Xbox/PS), and Gboard-ergonomic keyboard for Windows 10/11 and Android TV.
- Implemented a low-latency UDP motion streaming pipeline over Port 5002 injecting inputs directly into Win32 user32.dll APIs with *under 1ms latency*.
- Added real-time MediaProjection screen mirroring (540p--1080p), CameraX 16:9 Virtual Webcam (pyvirtualcam), and a non-reflowing Move/Resize HUD (0.65x--1.50x).

// =========================
// Achievements & Certifications
// =========================

== Achievements & Certifications

- *2nd Position (Runner-up)*: Udaan 2024 CSI National Project Exhibition (#link("https://drive.google.com/file/d/1cZ3wzqKVKBZ4E6DQ4UGW1C-OBbarSnfJ/view?usp=sharing")[Certificate])
- *AWS Academy Graduate — Cloud Foundations* (#link("https://www.credly.com/go/1mNIxVxM")[Certificate])
- *AWS Academy Graduate — Machine Learning Foundations* (#link("https://www.credly.com/go/olUPF91W")[Certificate])
- *React.js Essential Training* — LinkedIn Learning (#link("https://www.linkedin.com/learning/certificates/Adr69Q9vQcdM1iv-WezQ_t6Jqg4c")[Certificate])
