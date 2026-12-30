# Idempotent content seeds. Edit the content here and re-run:
#
#   bin/rails db:seed
#
# Every record is matched on a natural key with find_or_initialize_by, so
# re-running updates existing rows instead of creating duplicates.
# Leave unknown values as nil: the views render a visible TODO for them.

def upsert(model, key, attrs)
  record = model.find_or_initialize_by(key)
  record.assign_attributes(attrs)
  record.save!
  record
end

# ---------------------------------------------------------------------------
# Experience (newest first)
# ---------------------------------------------------------------------------
upsert Experience, { company: "Duniatex Group", role: "IT Staff" },
  location: "Jawa Tengah",
  employment_type: "Full-time",
  starts_on: Date.new(2026, 12, 1),
  ends_on: nil,
  current: true,
  url: "https://dpfscheduling.duniatex.com/",
  summary: "SAP ABAP financial reporting and internal Laravel web development.",
  position: 1,
  bullets: [
    "Built and enhanced a custom SAP ABAP reporting program for Payment Proposal and Payment Transaction reports, pulling payment, vendor and accounting data from REGUP, LFA1 and ACDOCA via Open SQL and internal tables.",
    "Designed a 12-field ALV report using ALV Function Modules with selection-screen filters (Company Code, Payment Order, Run Date, Identification ID, Vendor Number), Payment Order formatting and vendor master data integration.",
    "Developed, deployed on AWS Lightsail, and maintained Duniatex's internal DPF Scheduling web application in Laravel (dpfscheduling.duniatex.com) to manage and track production scheduling workflows.",
    "Implemented authenticated Laravel application modules, database-backed scheduling views and ongoing feature updates in collaboration with the internal IT team."
  ]

upsert Experience, { company: "Tagih.in", role: "Founder & Web Developer" },
  location: "Semarang",
  employment_type: "Founder",
  starts_on: Date.new(2026, 11, 1),
  ends_on: nil,
  current: true,
  url: "https://tagihin.winstonjs.dev",
  repo_url: nil,
  summary: "Founded and built an invoicing and split-bill web application.",
  position: 2,
  bullets: [
    "Founded and built Tagih.in (tagihin.winstonjs.dev) with Next.js 15, Server Actions, TypeScript and Tailwind CSS for invoice generation, management and split-bill tracking on Vercel.",
    "Architected persistence, file storage and Google OAuth authentication on Supabase (PostgreSQL), with Upstash Redis rate limiting and Sentry error tracking.",
    "Built automated A4 PDF invoice/receipt generation (pdfkit), transactional emails via Resend SMTP, and Xendit/Stripe payment workflows with AI-assisted receipt photo parsing."
  ]

upsert Experience, { company: "Alivia Residence", role: "Intern" },
  location: "Semarang",
  employment_type: "Internship",
  starts_on: Date.new(2026, 1, 1),
  ends_on: Date.new(2026, 7, 1),
  current: false,
  url: "https://aliviaresidence.com",
  repo_url: "https://github.com/Winskiii/AliviaResidence",
  summary: "Designed, built and shipped the company's real estate website.",
  position: 3,
  bullets: [
    "Designed and built the production real estate website in React, Vite, Tailwind CSS and Framer Motion: listings, unit specs, image galleries and WhatsApp inquiries.",
    "Set up SEO with React Router, React Helmet Async, per-page metadata, canonical URLs, a sitemap, robots.txt and Open Graph tags.",
    "Deployed on Cloudflare Workers with a custom domain and connected Google Search Console.",
    "Owned the whole lifecycle: front end, asset optimisation, deployment, domain setup and maintenance."
  ]

upsert Experience, { company: "PT PLN Nusantara Power", role: "Intern" },
  location: "Surabaya",
  employment_type: "Internship",
  starts_on: Date.new(2025, 9, 1),
  ends_on: Date.new(2025, 11, 1),
  current: false,
  url: nil,
  repo_url: nil,
  summary: "Security governance for the software development lifecycle.",
  position: 4,
  bullets: [
    "Wrote Secure SDLC (SSDLC) guidelines for a Generation Company Subholding of PT PLN (Persero).",
    "Added security controls to the forms teams fill in when requesting and developing applications."
  ]

# ---------------------------------------------------------------------------
# Selected work
# ---------------------------------------------------------------------------
upsert Project, { slug: "sports-facility-reservation" },
  title: "Sports Facility Reservation Website",
  kind: :web,
  year: 2026,
  featured: true,
  position: 1,
  summary: "A responsive booking site with layered front-end security, checked against the OWASP Top 10 2021.",
  description: "A reservation website for sports facilities, built with Next.js 14, TypeScript and Chakra UI. The focus was security on the front end: several layers of protection mapped to the OWASP Top 10 2021, then verified with functional, security and performance testing.",
  role: "Developer (ITS Computer Science)",
  tags: [ "Next.js 14", "TypeScript", "Chakra UI", "OWASP" ],
  stack: [ "Next.js 14", "TypeScript", "Chakra UI", "DOMPurify" ],
  built: [
    "A responsive reservation interface in Next.js 14, TypeScript and Chakra UI.",
    "Layered front-end security: a Content-Security-Policy, input sanitising with DOMPurify, and rate limiting.",
    "Security controls mapped to the OWASP Top 10 2021.",
    "Functional, security and performance tests, with an APDEX score of 0.9 or higher."
  ],
  repo_url: "https://github.com/Winskiii/TA",
  live_url: nil

upsert Project, { slug: "alivia-residence" },
  title: "Alivia Residence Website",
  kind: :web,
  year: 2026,
  featured: true,
  position: 2,
  summary: "Production real estate site with listings, a mortgage calculator and full SEO, running on Cloudflare Workers.",
  description: "The public website for Alivia Residence, a housing development in Semarang. I built it during my internship and took it from design to a live domain: listings, unit specifications, a mortgage calculator, galleries and WhatsApp inquiries, with SEO set up properly from the start.",
  role: "Internship. Design, front end, deployment, domain setup and maintenance.",
  tags: [ "React", "Vite", "Tailwind CSS", "Cloudflare Workers" ],
  stack: [ "React", "Vite", "Tailwind CSS", "Framer Motion", "React Router", "React Helmet Async", "Cloudflare Workers", "Google Search Console" ],
  built: [
    "Property listings, unit specs, a mortgage calculator, image galleries and WhatsApp inquiry links.",
    "SEO: React Router, React Helmet Async, per-page metadata, canonical URLs, sitemap, robots.txt and Open Graph tags.",
    "Deployment on Cloudflare Workers with a custom domain, connected to Google Search Console.",
    "Asset optimisation and ongoing maintenance."
  ],
  repo_url: "https://github.com/Winskiii/AliviaResidence",
  live_url: "https://aliviaresidence.com"

upsert Project, { slug: "sap-abap-self-study" },
  title: "SAP ABAP Self-Study Portfolio",
  kind: :sap,
  year: 2026,
  featured: true,
  position: 3,
  summary: "Hands-on ABAP exercises in Eclipse ADT on the SAP BTP ABAP Environment, from ALV to RFC/BAPI.",
  description: "A set of exercises I worked through on my own to cover the core of classic and modern ABAP development, written in Eclipse ADT against the SAP BTP ABAP Environment.",
  role: "Self-study",
  tags: [ "ABAP", "SAP BTP", "Eclipse ADT" ],
  stack: [ "SAP ABAP", "SAP BTP (ABAP Environment)", "Eclipse ADT" ],
  built: [
    "ALV reports",
    "Dialog programming",
    "Smart Forms",
    "BDC (batch data communication)",
    "RFC and BAPI calls",
    "Data Dictionary objects"
  ],
  repo_url: "https://github.com/Winskiii/sap-abap-portfolio",
  live_url: nil

upsert Project, { slug: "road-damage-detection-app" },
  title: "Android Road Damage Detection App",
  kind: :mobile,
  year: 2025,
  featured: false,
  position: 4,
  summary: "An Android app that uses the Roboflow and Gemini APIs to analyse road damage.",
  description: "An Android app for spotting and analysing road damage. It combines the Roboflow API and the Gemini API to give a more detailed read on the damage than detection alone.",
  role: "Developer (ITS Computer Science)",
  tags: [ "Android", "Roboflow", "Gemini API" ],
  stack: [ "Android", "Roboflow API", "Gemini API" ],
  built: [
    "Integration with the Roboflow API and the Gemini API for in-depth road damage analysis."
  ],
  repo_url: "https://github.com/Winskiii/FP-PPB",
  live_url: "https://drive.google.com/file/d/1HUqDVVYkMxYvdkNyj7Xs_1r-fMY4RLeX/view?usp=sharing"

upsert Project, { slug: "winskify" },
  title: "Winskify",
  kind: :web,
  year: 2026,
  featured: true,
  position: 5,
  summary: "A fast, security-hardened Spotify listening console, deep analytics dashboard, custom Smart Shuffle engine, and opt-in public showcase.",
  description: "A lightweight Spotify listening console and deep listening analytics dashboard built as a Next.js 15 BFF with React 19, TypeScript, Tailwind CSS v4, Supabase Postgres and Upstash Redis. Designed for low RAM and bandwidth usage (~102–151 kB First Load JS, zero Canvas videos) while adding a custom Smart Shuffle engine and full 4-week, 6-month and 1-year analytics.",
  role: "Creator & Full-Stack Developer",
  tags: [ "Next.js 15", "React 19", "TypeScript", "Supabase", "Upstash Redis" ],
  stack: [ "Next.js 15", "React 19", "TypeScript", "Tailwind CSS v4", "TanStack Query", "Supabase Postgres", "Upstash Redis", "Zod", "Vitest", "Playwright" ],
  built: [
    "Lightweight Next.js 15 BFF listening console with Spotify Web Playback SDK, TanStack Query, 25s server read cache and 7-day genre cache.",
    "Deep listening analytics suite across 4w / 6m / 1y windows: Top Tracks, Top Artists, Top Genres, Mood Ring, 6-Axis Mood Radar, 24h Mood Swing Clock, Calendar Log, Release Eras and Replay Radar.",
    "Custom Smart Shuffle engine and opt-in public listening showcase backed by Supabase Postgres and Upstash Redis rate limiting.",
    "Automated quality and security checks with Vitest, Playwright (with axe-core accessibility audits), Zod validation and bundle secret scanning."
  ],
  repo_url: "https://github.com/Winskiii/Winskify",
  live_url: "https://winskify.vercel.app/"

upsert Project, { slug: "traffic-accident-severity" },
  title: "Traffic Accident Severity Prediction",
  kind: :ml,
  year: 2025,
  featured: false,
  position: 6,
  summary: "Classification models that predict accident severity from 78,000+ road safety records.",
  description: "A machine learning classification project on the Kaggle \"Road Safety Analysis\" dataset, predicting how severe a traffic accident is likely to be.",
  role: "Developer (ITS Computer Science)",
  tags: [ "Classification", "Kaggle" ],
  stack: [ "Machine learning classification" ],
  built: [
    "Classification models for accident severity.",
    "Trained and evaluated on the Kaggle \"Road Safety Analysis\" dataset (78,000+ records)."
  ],
  repo_url: "https://github.com/Winskiii/Road-Safety",
  live_url: "https://shorturl.at/SDRM9"

upsert Project, { slug: "palm-oil-ripeness-detection" },
  title: "Palm Oil Ripeness Detection",
  kind: :ml,
  year: 2025,
  featured: true,
  position: 7,
  summary: "YOLOv12s object detection for four ripeness classes, tuned with Ray Tune. mAP50 0.76 on the test set.",
  description: "An object detection model that classifies palm oil fruit bunches into four ripeness classes. Hyperparameters were tuned with Ray Tune.",
  role: "Developer (ITS Computer Science)",
  tags: [ "YOLOv12s", "Ray Tune", "Object detection" ],
  stack: [ "YOLOv12s", "Ray Tune" ],
  built: [
    "A YOLOv12s detection model with 4 ripeness classes.",
    "Hyperparameter tuning with Ray Tune.",
    "mAP50 of 0.76 on the test set."
  ],
  repo_url: "https://github.com/Winskiii/FP-PDST",
  live_url: "https://drive.google.com/file/d/1iYcjn7jUFJxxg4UAH10o229-rHZhCdWl/view?usp=sharing"

upsert Project, { slug: "ar-waste-sorting-game" },
  title: "AR Waste Sorting Game",
  kind: :ar,
  year: 2025,
  featured: false,
  position: 8,
  summary: "A web AR \"paper toss\" game that teaches waste sorting, built with A-Frame, MindAR and CANNON.js.",
  description: "A browser-based augmented reality game: you toss items into the right bin, and the score depends on whether the waste type matches. Built for waste-sorting education.",
  role: "Developer (ITS Computer Science)",
  tags: [ "A-Frame", "MindAR", "CANNON.js" ],
  stack: [ "A-Frame", "MindAR (image tracking)", "CANNON.js (physics)" ],
  built: [
    "Image tracking with MindAR to anchor the game in the real world.",
    "Throwing physics with CANNON.js.",
    "Scoring based on detecting the waste type."
  ],
  repo_url: "https://github.com/Winskiii/Bin",
  live_url: "https://drive.google.com/file/d/10VW6omZSKhUtXAfU0InQ-8V12Avwv8yR/view?usp=sharing"

# ---------------------------------------------------------------------------
# Skills (plain grouped lists, no levels)
# ---------------------------------------------------------------------------
[
  [ "SAP", [ "SAP ABAP", "Eclipse ADT", "ALV Reports", "Dialog Programming", "Smart Forms", "BDC", "RFC/BAPI", "Data Dictionary", "Open SQL" ] ],
  [ "Web", [ "React", "Next.js", "TypeScript", "Ruby", "Ruby on Rails", "Laravel", "Django", "Rust", "Vite", "Tailwind CSS", "Chakra UI", "Framer Motion", "Supabase", "Upstash Redis", "Sentry", "Stripe", "Xendit", "Resend", "AWS Lightsail", "Vercel", "Cloudflare Workers", "SEO" ] ],
  [ "Data & AI", [ "Python", "SQL", "Machine learning classification", "Time Series", "YOLO object detection", "Small Language Models", "MCP (Model Context Protocol)", "Roboflow", "Ray Tune" ] ],
  [ "Security & Process", [ "SDLC governance", "SSDLC", "OWASP Top 10", "Requirements analysis", "Microservices" ] ],
  [ "Design & Media", [ "Figma (UI/UX prototyping, design systems, user flow mapping)", "Photography", "Video editing" ] ],
  [ "Software used", [ "Antigravity", "Claude Code", "Figma", "SAP", "AWS Lightsail", "BurpSuite", "OWASP ZAP 2.17.0", "Adobe (Photoshop, Premiere Pro, Lightroom, Acrobat)", "Anaconda", "Android Studio", "Blender", "MySQL", "PostgreSQL", "HeidiSQL", "MongoDB", "XAMPP", "Postman", "Eclipse IDE", "LiClipse", "Docker", "Kubernetes", "Istio", "Unity", "Canva" ] ],
  [ "Working style", [ "Leadership", "Teamwork", "Team management", "Problem solving", "Public speaking" ] ]
].each_with_index do |(name, items), index|
  upsert SkillGroup, { name: name }, items: items, position: index + 1
end

# ---------------------------------------------------------------------------
# Education
# ---------------------------------------------------------------------------
upsert Education, { school: "Institut Teknologi Sepuluh Nopember", degree: "Bachelor of Computer Science" },
  slug: "its-surabaya",
  location: "Surabaya",
  starts_on: Date.new(2022, 7, 1),
  ends_on: Date.new(2026, 10, 1),
  note: "GPA 3.36 / 4.00",
  description: "Studied Computer Science at Institut Teknologi Sepuluh Nopember (ITS) in Surabaya. Built full-stack web, mobile, machine learning and web AR projects, learned SAP ABAP on my own time, and served in the documentation bureau at HMTC ITS.",
  highlights: [
    "Sports Facility Reservation Website (Next.js 14, OWASP Top 10 2021, APDEX >= 0.9)",
    "Self-taught SAP ABAP on Eclipse ADT & SAP BTP ABAP Environment",
    "Palm Oil Ripeness Detection (YOLOv12s + Ray Tune, mAP50 0.76)",
    "Deputy Head of Documentation Bureau at HMTC ITS across two terms"
  ],
  position: 1

upsert Education, { school: "SMA Kolese Loyola", degree: "Senior High School, Science" },
  slug: "sma-kolese-loyola",
  location: "Semarang",
  starts_on: Date.new(2019, 7, 1),
  ends_on: Date.new(2022, 5, 1),
  note: nil,
  description: "I completed my high school education in the Natural Sciences track at SMA Kolese Loyola, a renowned Jesuit institution in Semarang founded in 1949. Recognized for its academic excellence—ranking #1 in Semarang, #3 in Central Java, and #28 nationwide in the 2022 LTMPT Top 1,000 schools based on UTBK scores (611.291)—Loyola built my analytical foundation in math and science while instilling the Ignatian ethos of being \"Men and Women for Others.\"",
  highlights: [],
  position: 2

upsert Education, { school: "Short courses", degree: "Completed in 2026" },
  slug: "short-courses",
  location: nil,
  starts_on: nil,
  ends_on: nil,
  note: "10 verified credentials",
  description: "Ten short courses and verified credentials completed in 2026 across Django, Microservices & Kubernetes (Istio), UI/UX design, JavaScript, HTML, SQL, AI ethics, cybersecurity, IoT and business.",
  highlights: [
    {
      "title" => "Introduction to Graphic Design; Basics of UI/UX",
      "issuer" => "Simplilearn SkillUP",
      "url" => "https://simpli-web.app.link/e/ybVQMY6BK8b",
      "image" => "certs1.png"
    },
    {
      "title" => "JavaScript Essentials 1",
      "issuer" => "Cisco Networking Academy & JS Institute",
      "url" => "https://www.credly.com/badges/d32d7066-2319-45a9-9557-0f010849c88c/public_url",
      "image" => "certs2.png"
    },
    {
      "title" => "Introduction to IoT",
      "issuer" => "Simplilearn SkillUP",
      "url" => "https://simpli-web.app.link/e/XxX0oGq3I8b",
      "image" => "certs3.png"
    },
    {
      "title" => "Managing a Business Venture",
      "issuer" => "Cisco Networking Academy",
      "url" => "https://www.credly.com/badges/5a176164-662e-4252-aeee-e7c95c4a2b3e/public_url",
      "image" => "certs4.png"
    },
    {
      "title" => "Introduction to Cybersecurity",
      "issuer" => "Cisco Networking Academy",
      "url" => "https://www.credly.com/badges/f86ff0b9-f0d3-4d60-a3f7-8ad239d65f0f/public_url",
      "image" => "certs5.png"
    },
    {
      "title" => "HTML Essentials",
      "issuer" => "Cisco Networking Academy & JS Institute",
      "url" => "https://www.credly.com/badges/3ad4246a-5a7b-4a92-8efd-dad4b39cd144/public_url",
      "image" => "certs6.png"
    },
    {
      "title" => "Advanced SQL",
      "issuer" => "Kaggle Learn",
      "url" => "https://www.kaggle.com/learn/certification/winstonjuliands/advanced-sql",
      "image" => "certs7.png"
    },
    {
      "title" => "Intro to AI Ethics",
      "issuer" => "Kaggle Learn",
      "url" => "https://www.kaggle.com/learn/certification/winstonjuliands/intro-to-ai-ethics",
      "image" => "certs8.png"
    },
    {
      "title" => "Getting started with Microservices with Istio and IBM Cloud Kubernetes Service",
      "issuer" => "IBM / Cognitive Class",
      "url" => "https://courses.cognitiveclass.ai/certificates/bd41bd65db2541178cfb52f7a09b6258",
      "image" => "certs9.png"
    },
    {
      "title" => "Build a Personal Movie Recommender with Django",
      "issuer" => "IBM / Cognitive Class",
      "url" => "https://courses.cognitiveclass.ai/certificates/78185d62fe844b42be80a1a0ffc82f30",
      "image" => "certs10.png"
    }
  ],
  position: 3

# ---------------------------------------------------------------------------
# Organisations
# ---------------------------------------------------------------------------
Organization.where.not(slug: %w[hmtc-its idsecconf]).destroy_all

upsert Organization, { name: "HMTC ITS", role: "Deputy Head of Documentation Bureau" },
  slug: "hmtc-its",
  location: "Surabaya",
  period_label: "Aug 2024 – Jan 2026",
  description: "Himpunan Mahasiswa Teknik Computer-Informatika, the Informatics student association at ITS.",
  bullets: [ "Documented every association event, in photo and video, across two terms." ],
  position: 1

upsert Organization, { name: "Indonesia IT Security Conference (IDSECCONF)", role: "Head of Documentation Bureau" },
  slug: "idsecconf",
  location: "Surabaya",
  period_label: "Oct 2024",
  description: "Annual information technology security conference running since 2008 for students, the general public and IT security practitioners.",
  bullets: [],
  position: 2

puts "Seeded: #{Experience.count} experiences, #{Project.count} projects, #{SkillGroup.count} skill groups, " \
     "#{Education.count} education entries, #{Organization.count} organisations."
