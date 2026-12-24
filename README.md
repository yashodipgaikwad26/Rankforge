# RankForge

Exam preparation platform for DBATU (B.Tech) and MSBTE (Diploma) students.

Live site: https://yashodipgaikwad26.github.io/Rankforge

## The problem
Students often receive important questions (IMP) only one or two days before the exam. RankForge gives them structured preparation material during the semester.

## Features
- Sign up, log in and a saved student profile (programme, branch)
- Subjects by semester with a free syllabus outline
- Paid IMP PDFs: UPI QR payment, manual verification and protected download with a buyer watermark
- Study Room: exam countdown, progress tracker, streak, daily questions and mock paper
- Community: doubt board and paper sharing
- Admin dashboard: approve payments and upload PDFs

## Tech stack
HTML, CSS, JavaScript, SQL (PostgreSQL), Supabase (Auth, Database, Storage), GitHub Pages

## Security
Row Level Security restricts every student to their own data. Paid PDFs sit in a private storage bucket, and only approved buyers can open them.

## Setup
1. Create a Supabase project and run `setup.sql`, then `upgrade.sql`.
2. In `index.html`, fill CONFIG with the Project URL, publishable key and UPI ID.
3. Host the files on GitHub Pages.
4. Create an account and add yourself to the `admins` table.

Developed by Yashodip Gaikwad.
