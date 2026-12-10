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
// Technical Skills
// =========================

== Technical Skills

- *Languages*: Python, Java, TypeScript, JavaScript, SQL, C
- *Frontend & Mobile*: React 19, Next.js, React Native, Tailwind CSS, Vite, HTML5/CSS3
- *Backend & Systems*: Node.js, Express, Flask, RESTful APIs, WebSockets, UDP Sockets, Win32 API
- *Databases & Cloud*: PostgreSQL, MySQL, MongoDB, Supabase, AWS (EC2, S3, IAM)
- *Developer Tools*: Git, GitHub, Linux / Bash, Postman, Android Studio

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

== Featured Projects

#project(
  name: "Shree Mewa — Commercial Boutique & Gifting E-Commerce Store",
  dates: custom-dates("Sep 2026", "Present"),
  tech-used: "React 19 | TypeScript 5.8 | Tailwind CSS v4 | Vite 6 | Web Share API",
  url: "github.com/AgrShubham/ShreeMewa",
)
- Designed and deployed a commercial bespoke gifting platform for a premier dry fruits boutique, translating packaging specifications into an interactive, mobile-responsive UI.
- Built a custom React state-driven hamper builder with real-time price calculation, dynamic box finish selection, and laser monogram personalization preview.
- Eliminated cart abandonment on custom luxury hampers (Rs. 25,000+) by engineering an automated WhatsApp concierge checkout funnel encoding configurations into deep-links.
- Optimized frontend asset delivery with Vite 6 and Tailwind CSS v4, achieving near-instant initial render (under 0.8s) and smooth 60fps micro-interactions.
- Built a client-side digital lookbook print engine leveraging dedicated CSS \@media print stylesheets, enabling instant generation of formatted offline PDF catalogs.

#project(
  name: "Remote Trackpad & Gamepad Pro — Turn Smartphone into PC Trackpad & Gamepad",
  dates: custom-dates("Sep 2026", "Present"),
  tech-used: "React Native | TypeScript | Python 3.11 | Android SDK | UDP Sockets | Win32 API",
  url: "github.com/AgrShubham/Remote-trackpad-app",
)
- Engineered an open-source wireless peripheral ecosystem transforming Android devices into a precision trackpad, 3-mode gamepad (Arc/Xbox/PS), and Gboard-ergonomic keyboard for Windows PCs and Android TV.
- Eliminated TCP head-of-line blocking by architecting a custom UDP datagram streaming pipeline over Port 5002 with *under 1ms execution latency* into Win32 APIs.
- Implemented real-time MediaProjection screen mirroring (540p--1080p) and CameraX HD webcam streaming normalized to 16:9 via pyvirtualcam for native OBS, Zoom, and Teams support.
- Architected a matte monochrome UI with a non-reflowing Move/Resize HUD (0.65x--1.50x), deadband tuning (5%--30%), and independent mouse/keyboard audio-haptic feedback.

#project(
  name: "Remote Trackpad Web — Turn Smartphone Browser into PC Mouse",
  dates: custom-dates("Nov 2025", "Sep 2026"),
  tech-used: "Python | Flask | Socket.IO | JavaScript (ES6+) | Web Audio API | Pynput",
  url: "github.com/AgrShubham/Remote_trackpad_web",
)
- Engineered a zero-installation input server allowing mobile browsers on local Wi-Fi to control desktop cursor navigation without downloading third-party mobile apps.
- Synthesized real-time tactile acoustic feedback using the *Web Audio API* (1750Hz snap + 220Hz clack), bypassing iOS Safari native vibration restrictions.
- Synchronized client-side touch events using requestAnimationFrame batching, reducing WebSocket packet flooding while maintaining smooth 60fps tracking.
- Implemented multi-touch gesture recognition for 2-finger inertial scrolling, virtual drag-and-drop, and desktop media control shortcuts.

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
- *Coursework*: Data Structures & Algorithms, Operating Systems, Computer Networks, DBMS, Object-Oriented Programming, Software Engineering

// =========================
// Honors & Certifications
// =========================

== Honors & Certifications

- *2nd Position (Runner-up)*: Udaan 2024 CSI (Computer Society of India) National Project Exhibition (#link("https://drive.google.com/file/d/1cZ3wzqKVKBZ4E6DQ4UGW1C-OBbarSnfJ/view?usp=sharing")[Certificate])
- *React.js Essential Training* — LinkedIn Learning (#link("https://www.linkedin.com/learning/certificates/Adr69Q9vQcdM1iv-WezQ_t6Jqg4c")[Certificate])
- *AWS Academy Graduate — Cloud Foundations* (#link("https://www.credly.com/go/1mNIxVxM")[Certificate])
- *AWS Academy Graduate — Machine Learning Foundations* (#link("https://www.credly.com/go/olUPF91W")[Certificate])
