// Edit the text below, then build:  typst compile --font-path fonts resume.typ ../Obam-Olohu-Resume.pdf
#let green = rgb("#00643c")
#let soft = rgb("#456455")
#set document(title: "Obam Isaiah Olohu, Resume", author: "Obam Isaiah Olohu")
#set page(paper: "a4", margin: (x: 17mm, top: 15mm, bottom: 14mm))
#set text(font: "Archivo Resume", size: 11pt, fill: rgb("#0c1f16"), lang: "en", hyphenate: false)
#set par(leading: 0.66em, spacing: 0.9em)
#set list(marker: text(fill: green)[•], indent: 0pt, body-indent: 6pt, spacing: 0.72em)
#show link: set text(fill: green)
#show heading.where(level: 2): it => block(above: 20pt, below: 11pt, sticky: true, grid(columns: (auto, 1fr), column-gutter: 8pt, align: horizon,
  text(font: "Archivo Display", weight: 800, size: 15pt, fill: green, it.body), line(length: 100%, stroke: 0.8pt + green)))

#let row(left, body) = block(above: 0pt, below: 13pt, breakable: false, grid(columns: (31mm, 1fr), column-gutter: 5mm, text(fill: soft, left), body))
#let job(when, role, org, body) = row(when, [#text(weight: 700, role) \ #text(fill: soft, org) #v(1pt) #body])
#let fix(problem, answer) = grid.cell([#text(weight: 700, problem) \ #answer])
#let project(name, url, stack, body) = [#text(weight: 700, if url == none { name } else { link(url, name) }) \ #body \ #text(fill: soft, size: 10pt, stack)]

// Header
#place(top + left, dx: -17mm, dy: -15mm, rect(width: 211mm, height: 44mm, fill: green))
#block(height: 21mm, below: 0pt, {
  set text(fill: white)
  show link: set text(fill: white)
  show link: underline.with(offset: 2pt)
  grid(columns: (1fr, auto), align: (left + horizon, left + horizon),
    stack(spacing: 11pt,
      heading(level: 1, text(font: "Archivo Display", weight: 800, size: 33pt, "Obam Isaiah Olohu")),
      text(size: 13pt, weight: 600)[Full-stack developer: Python, cloud and AI backend]),
    text(size: 10pt)[#link("mailto:olohuobam@gmail.com")[olohuobam\@gmail.com] \ +234 806 715 1976 \ Akure, Nigeria, open to remote \
      #link("https://olohuobam.github.io/obam_resume_/")[Portfolio] #h(6pt) #link("https://www.linkedin.com/in/obamolohu/")[LinkedIn] #h(6pt) #link("https://github.com/olohuobam")[GitHub]])
})
#v(15mm)

International developer in Nigeria. I build products, bring them to market, help them sell and secure their payments. Clients in the US, Denmark, Dubai and Nigeria, with products now live and earning. SEO since 2019. I learned to code before AI could do it for me, so I can check and fix what it writes. I learn fast, and I pick whichever language solves the problem. *Available for six-month industrial training (SIWES) in 2027.*

== Problems I’ve solved
#grid(columns: (1fr, 1fr), column-gutter: 8mm, row-gutter: 13pt,
  fix[Fake payment confirmations][Built a webhook that checks each HMAC-SHA512 signature and rejects forgeries.],
  fix[Checkout running ahead of the AI][Added a step that holds the redirect until the customer’s AI-written content is saved.],
  fix[Playlists failing with no error][Traced it to the central Spotify account missing from the app’s user allowlist.],
  fix[Paid videos that had to stay private][Built signed playback tokens that expire after two hours and need a server-side check.],
  grid.cell(colspan: 2)[#text(weight: 700)[A store short on organic sales] \ Rebranded DeevBody Nigeria and did its SEO, which doubled organic sales.])

== Experience
#job[2026 to present][Lead Full-Stack Developer][Excellence Estate LLC, US client][
  - Sole developer of a creator subscription platform on Supabase and Vercel.
  - Built crypto billing, chat, a store, an admin panel and an AI support chatbot.]
#job[2026][Reviewer][Mercor, AI training][
  - Worked on AI training projects and moved up to reviewer.]
#job[Six months][Backend Engineer][#link("https://casinoaftaler.dk")[Casinoaftaler.dk], Denmark][
  - Backend work on a Danish guide that compares licensed online casinos.
]
#job[2024 to present][Freelance Full-Stack Developer][Direct clients and agencies][
  - Take products from requirements to launch, database to payments.
  - Clients: #link("https://melodymedicine.com")[Melody Medicine], #link("https://approvedin.com")[ApprovedIn], #link("https://numoree.com")[NUMOREÉ], #link("https://butterflyszn.com")[Butterfly SZN], #link("https://www.maharat.com/ar/")[Maharat], #link("https://maharatmechanicalworks.com")[Maharat Mechanical Works] in Dubai, #link("https://marvyglobaldigitalhub.com")[Marvy Global Digital Hub], Get It Gone Junk Removal, Umoja Services Inc. and Hotel L’Afrique.]
#job[2022 to present][Senior Blockchain and Full-Stack Developer][ChainForge Labs][
  - Lead Ethereum and Solana node setup, syncing, security and monitoring.
  - Built REST and GraphQL APIs over node data, and live React dashboards.
  - Built headless React storefronts that raised conversion by 50%.
  - Mentor junior developers.]
#job[2020 to 2022][Full-Stack Web3 Developer][NexBlock Technologies][
  - Ran Bitcoin and EVM nodes handling thousands of RPC requests a day.
  - Built Node.js and Express services, DeFi interfaces and technical SEO.]
#job[2019 to 2020][Frontend Developer and SEO Specialist][Freelance][
  - First client was #link("https://www.lifeonlifesterms.net")[Life on Life’s Terms], a US nonprofit. Then online stores, sales funnels and course platforms.]

== Selected projects
#grid(columns: (1fr, 1fr), column-gutter: 8mm, row-gutter: 15pt,
  project("Kudiguard", "https://olohuobam.github.io/obam_resume_/kudiguard/", "Python, FastAPI, SQLAlchemy")[My own product. Checks card and crypto payments for forgery, replays and wrong amounts before a shop delivers.],
  project("ALO", none, "React Native, Expo, Supabase")[My own mobile app, in development. African folktales, proverbs and history, with reviewed uploads and badges.],
  project("Melody Medicine", "https://melodymedicine.com", "Supabase, Spotify Web API, OAuth")[Built the whole app. It turns a person’s past into playlists for people living with dementia.],
  project("NUMOREÉ", "https://numoree.com", "Next.js, Prisma, PostgreSQL, Stripe")[Built a US marketplace for premium phone numbers on the RingBoost Partner API.],
  project("Butterfly SZN", "https://butterflyszn.com", "Shopify, Claude API, Supabase, Klaviyo")[Built an AI-personalized self-work map: quiz, payment, branded PDF and email delivery.],
  project("ApprovedIn", "https://approvedin.com", "Base44, Stripe, Twilio, Resend")[Worked on a compliance platform for Florida community associations.],
  project("Maharat", "https://www.maharat.com/ar/", "Stripe")[Worked on payment integration for an Arabic online learning platform.],
  project("3D headphone configurator", "https://headphone-configurator-steel.vercel.app", "Next.js, Three.js, React Three Fiber, GSAP")[Live colour and material changes on a 3D product. Also built a #link("https://3d-brabus-explore.vercel.app")[3D car parts explorer].],
  grid.cell(colspan: 2, project("Alesh Terminal", none, "C, Linux")[A Unix shell with command parsing, PATH lookup, fork/execve and built-ins.]))

== Skills
#let skill(a, b) = block(below: 8pt, grid(columns: (31mm, 1fr), column-gutter: 5mm, text(weight: 700, a), b))
#skill[Backend][Python, FastAPI, Django REST Framework, Node.js, Express, GraphQL, C. Learning Go.]
#skill[AI, automation][Claude API, AI integrations, chatbots, automation, data processing]
#skill[Cloud and data][AWS, Docker, Linux, Nginx, CI/CD, Vercel, PostgreSQL, Supabase, MongoDB, MySQL, Redis]
#skill[Frontend, Web3][TypeScript, React, Next.js, Three.js, React Native, Web3.js, Ethers.js]
#skill[SEO][Keyword research, competitor analysis, technical and on-page SEO]

== Education
#row[Expected 2028][*B.Tech. Computer Science* \ Federal University of Technology Akure (FUTA), 400 Level of 5]
#row[2021 to 2023][*Full-Stack Software Engineering Programme* \ #link("https://www.alxafrica.com")[ALX Africa]. C, Linux and Bash, learned without AI. Built my own Unix shell.]
