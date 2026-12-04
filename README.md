# Posware website prototype (static)

A click-through prototype of the Posware marketing website. Plain HTML, CSS and JavaScript: no server code,
no database, no sign-in.

What is inside `site/`:
- Landing page with plans (Starter ₹4,500, Growth ₹9,999, Enterprise Custom; Monthly / Yearly switch) and the FAQ
  with answers (click a question to open it)
- Pricing page with the full plan comparison and its FAQ
- Industry pages (7)
- No forms: Support and Talk to sales links also go to the Coming soon page
- Coming soon page with the countdown to launch, 16 December 2026
- Legal and policy pages, linked from the footer (Product / Legal / Policies columns): Terms & conditions,
  Privacy policy, Cookie policy, Acceptable use, Billing policy, Refund policy, Support & SLA, Data retention

Every **Sign in**, **Get started**, **Support** and **Talk to sales** link goes to the Coming soon page.

## Open it

Double-click `start.command` (macOS). It opens http://localhost:8080 in your browser. Close the Terminal window to stop.

## Put it on GitHub and deploy on Vercel

This folder is ready to be a GitHub repository as it is (`vercel.json` tells Vercel to serve `site/`, no build step).

1. Create an empty repository on GitHub, then in this folder:

       git init
       git add .
       git commit -m "Posware website prototype"
       git branch -M main
       git remote add origin https://github.com/<you>/<repo>.git
       git push -u origin main

2. On vercel.com: Add New → Project → import that repository → Deploy.
   Leave Framework Preset as "Other" and the build settings empty; `vercel.json` already sets them.

Every push to `main` deploys again.

## Open it on this Mac

Or from a terminal:

    cd site && python3 -m http.server 8080

Opening `site/index.html` directly from Finder does not work fully: the pages link to each other with
`/pricing/`-style paths, which need a small web server. Any static host also works (Netlify, Vercel, S3,
GitHub Pages at a domain root): upload the contents of `site/`.

## Rebuild from the repo

    cd frontend/website
    pnpm build:prototype
    # output: frontend/website/.next-static/  -> copy into site/
