# Posware website prototype (static)

A click-through prototype of the Posware marketing website. Plain HTML, CSS and JavaScript: no server code,
no database, no sign-in.

What is inside `site/`:
- Landing page with the product video (`site/video/posware-demo.mp4`, 1080p, 2 min 18 s) in "See Posware in action",
  plans (Starter ₹4,599, Growth ₹9,999, Enterprise Custom; Monthly / Yearly switch) and the FAQ with answers
- Pricing page with the full plan comparison and its FAQ
- Industry pages (7)
- Support / Book a demo form (`/support`). It sends the enquiry to the Posware API (https://app.staging.posware.in,
  POST /api/sales/enquiries), which saves it and emails the sales team (SALES_ENQUIRY_EMAILS on that server).
  The API only accepts the form from addresses listed in WEBSITE_ORIGIN on that server: add this site's Vercel address there.
- Legal and policy pages, linked from the footer (Product / Legal / Policies columns): Terms & conditions,
  Privacy policy, Cookie policy, Acceptable use, Billing policy, Refund policy, Support & SLA, Data retention

Every **Sign in**, **Get started** and plan button opens the Book a demo form (no self sign-up; customers we set up
sign in at the app directly).

How it is made: in the POSWARE repo, `pnpm --filter @retailos/website build:prototype`, then copy
`frontend/website/.next-static/` into `site/` (keep `site/video/`).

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
