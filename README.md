# TripSplit
Collaborative group trip planner: multi-stop routes, per-leg travel modes, expense tracking with late-joiner rules, live balances and a minimised settlement plan.

**Live:** https://trip-ashy-five.vercel.app/ · **Code:** https://github.com/Tisha-Ganvir/trip-

## Features
- Create a trip (name, origin, destination, dates, currency); join via code or link `#CODE`
- Roles: Admin (marks members left/rejoined, deletes expenses, closes trip) and Member
- Route: unlimited stops; add after any stop, edit, reorder, delete; travel mode per leg (car/cab, bus, train, flight, bike, walk); arrival time, stay, notes
- Expenses: title, amount, category, date, payer, equal or exact split, pre-booked costs
- Live sync across users (Supabase realtime + 6s polling fallback)
- Live balances; end-of-trip summary with total, per-person spend, paid vs consumed, category and day-wise charts, settlement plan
- Extras: one-click Rajasthan demo trip, switch demo user, dark mode

## Tech stack
Plain HTML/JS, Supabase (Postgres + realtime), Vercel. No login: each browser is a "demo account"; use *Switch demo user* to act as another person.

## Setup (local or deploy)
1. Create a Supabase project, run `schema.sql` in the SQL Editor.
2. Put Project URL and anon key into `config.js` (see `.env.example`).
3. Local: `npx serve .` then open the shown URL. Deploy: import the repo in Vercel (framework: Other) and deploy.

## Logic
- **Late joiner / leaver:** a person is pre-selected for an expense only if `joined <= expense date <= left`. Others appear disabled; only the Admin can include them explicitly.
- **Money:** all amounts are integer cents. Equal split: `floor(total/n)` each, remainder cents go one each to the first people (sorted by id), so shares always sum exactly. Exact splits must total the amount.
- **Own share:** net = paid − consumed, so a payer's own share is never owed to themselves.
- **Settlement:** greedy debt simplification: repeatedly match the largest debtor with the largest creditor; circular debts cancel because only net balances are used.
- **Concurrency:** every stop, member and expense is its own row; field edits use an atomic JSON merge (`merge_doc`), so simultaneous edits don't overwrite each other.
- All money logic is deterministic code; no LLM.

## Declaration
Built with AI assistance (Claude); declared per hackathon rules.

## Screenshots
Add screenshots here.
