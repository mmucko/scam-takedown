---
name: scam-takedown
description: Use when a phishing message, fake job offer, fake recruiter, romance or crypto scam, or any fraudulent link reaches you (LinkedIn, email, SMS, social DM) and you want to identify the infrastructure behind it and get it taken down through the right abuse channels.
---

# Scam Takedown

## Overview

A scam runs on infrastructure someone else owns: a domain, a web host, a backend, an email relay. You cannot punch the scammer, but you can get every piece of their setup suspended by the companies that provide it. This skill turns a scam message into a verified evidence packet and a set of abuse reports that takes the operation offline.

**One principle: passive recon, then report. Never retaliate.** You only read public records (WHOIS, DNS, public pages). You do not hack, you do not flood their forms with fake data, you do not accuse people whose only link is a shared username. The damage is done by the hosting provider pulling the plug, not by you touching their server.

## When to use

- An unsolicited job offer, investment tip, prize, parcel notice, or "verify your account" message with a link.
- A fake recruiter on LinkedIn pointing to a booking or "assessment" site.
- Any message where the money or the urgency does not add up.

**When NOT to use:** a real dispute with a known company, or anything where you would need to log in, pay, or submit data to investigate. If investigating requires entering credentials, stop.

## Step 1 - Preserve evidence first

Before clicking anything or replying:

- Screenshot the full message and the sender profile.
- Copy the raw link text (do not click it).
- Save everything to `~/Documents/BACKUPS/YYYY-MM-DD-<scam>/evidence/`.

Evidence first, because scam infrastructure rotates within hours.

## Step 2 - Passive recon

Run the bundled script on the scam domain:

```bash
./recon.sh slothr.us ~/Documents/BACKUPS/2026-06-11-slothr/recon
```

It gathers, read-only: registry WHOIS (registrar + registrant + creation date), DNS (A/AAAA/NS/MX/TXT), reverse PTR and IP owner, certificate history from crt.sh, and the public page plus its JavaScript bundle, grepped for backend URLs, contact emails, EmailJS/Telegram/webhook relays, and crypto/wallet strings.

A domain registered days ago, on parking nameservers, hardcoding a real company's name, is a scam with near-certainty.

## Step 3 - Build the IOC table

From the recon output, list the indicators of compromise: phishing domain and full URL, any lure/app subdomain, the backend host, the host IP and provider, the registrar, the creation date, the registrant email/phone, any email-relay IDs, and the impersonated brand. This table is the body of every report. See `examples/` for a finished one.

**Exclude name collisions.** A real person sharing a username with a throwaway email is NOT the scammer. Documentation placeholders (e.g. the canonical `0x742d35Cc...` Ethereum address) are NOT real wallets. Say so explicitly; never accuse on a coincidence.

## Step 4 - Map abuse contacts (verified only)

| Layer | Where to report |
|---|---|
| Web host (from IP owner / PTR) | the provider's `abuse@` (e.g. `abuse@hostinger.com`) |
| Backend host | that provider's abuse channel (e.g. `abuse@render.com`) |
| Registrar | registrar `abuse@` + WHOIS-inaccuracy complaint |
| Email relay | the relay's official contact form |
| Impersonated brand | the brand's contact form / Discord / X - so they warn users |
| Anti-phishing feeds | Google Safe Browsing, PhishTank, Netcraft, Microsoft, APWG |

**The verified-address rule (learned the hard way): never guess a company's abuse address.** Hosts and registrars reliably honor `abuse@<provider>` (RFC 2142). But product companies (brand owners, SaaS relays) often hide their address - guessing `legal@` or `support@` gets you a 550 bounce. For those, use the official **web contact form**, Discord, or X DM. Confirm the host/registrar address resolves before relying on it.

See `abuse-contacts.md` for the standard channels and the web-form list.

## Step 5 - File the reports

Fill the templates in `templates/` with your IOC table. Send in impact order: **host first** (kills the site), then backend, then registrar, then relay, then brand, then the anti-phishing feeds. Attach the evidence PDF. Log the date/time of each.

## Step 6 - The message to the scammer (optional, last)

A reply is optional and usually counterproductive. If you send one:

- **Only after the reports are filed.** Warning them first makes them rotate everything and dodge the takedown.
- **Silent is stronger.** Letting their whole stack drop with no warning hurts more than a message.
- Cold facts, no threats. Reciting their own email/host/backend and naming who you reported to unsettles them; empty threats tell them you have nothing.
- Send once. Do not get baited into a back-and-forth.

## Safety boundaries

- Public records and public pages only. No authentication, no probing beyond a public homepage/health check, no submitting data to their forms.
- No retaliation, no "hacking back" - it is illegal and it exposes you.
- No accusations built on username or address coincidences.

## Common mistakes

| Mistake | Fix |
|---|---|
| Guessing `legal@`/`support@` for a brand | Use their web form; bounces waste the report |
| Replying before reporting | Report first; the reply tips them off |
| Naming a name-collision person as the scammer | Exclude coincidences explicitly |
| Clicking the link to "see what it is" | Recon passively; never run their "app" |
| Reporting only the domain | Report every layer: host, backend, registrar, relay |
