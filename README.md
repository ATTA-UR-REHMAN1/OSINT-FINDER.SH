# OSINT-FINDER.SH
🕵️‍♂️ Email OSINT Finder — Advanced Email Intelligence Tool (Bash)

A powerful, professional-grade Open-Source Intelligence (OSINT) tool built in Bash for Kali Linux.
Designed for cybersecurity analysts, penetration testers, DFIR teams, and ethical hackers who need fast, reliable, automated email intelligence collection.

This tool performs a complete public-information investigation on any email address using legal OSINT methods only, compiling results into an organized HTML report, and optionally opening additional OSINT search tabs in your browser.

🚀 Overview

Email OSINT Finder automates advanced data-gathering techniques to help identify a user’s online footprint from nothing more than an email address.
It extracts usernames, checks for associated social accounts, scans for developer activity, and leverages public metadata from major online platforms.

The tool combines:

Bash scripting

API lookups

Google dorks

Social media enumeration

Hashing (MD5 → Gravatar)

Automated browser-based OSINT

Parallel execution for speed

Machine-readable reports

All in a single, lightweight, no-install-required script.

🔍 What This Tool Can Do
✔ Email Validation

Ensures the user input matches a valid email format before performing any scan.

✔ Gravatar Intelligence Collection

Generates MD5 hash of the email

Queries public Gravatar profile endpoints

Detects whether the email is associated with an active online identity

✔ GitHub Activity Scanning

Checks GitHub commits related to the email

Determines whether the email is used for development activity

Helps uncover aliases or usernames

✔ Username Extraction & Recon

Extracts the username from before the @ symbol and searches it across:

Instagram

Facebook

Twitter

GitHub

Google

LinkedIn

This often reveals accounts even when the exact email is not public.

✔ Automated Social Media OSINT

Opens browser tabs with prebuilt Google search queries:

Direct email queries

Email + specific platform searches

Username-only searches

This provides wider context and allows analysts to manually investigate easily.

✔ HTML Report Generator

Creates a clean, styled report containing:

Target email

Extracted username

Gravatar hash

Direct OSINT search links

Social media profile patterns

Metadata collected by the tool

Reports can be archived, shared, or added to case files.

⚙️ Technical Highlights

Written entirely in Bash for fast execution

Linux-native (ideal for Kali, Parrot, Ubuntu, etc.)

Autonomous module execution

Parallel scanning using background processes

Fully portable, no external dependencies beyond curl
