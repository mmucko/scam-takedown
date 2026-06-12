# Example case - fake recruiter, June 2026

The case this toolkit was built from. A LinkedIn account impersonated a real Web3 gaming company and
sent a fake job offer linking to a scheduling site registered three days earlier.

## Fact sheet (indicators)

| Type | Value |
|---|---|
| Scam domain | slothr.us |
| Lure URL | https://slothr.us/calendar/p001zaagk6mCukxZDhzhNqk0 |
| Lure app subdomain | app.slothr.us/v108/ |
| Backend (still live) | device-lock-backend.onrender.com |
| Host IP | 2.25.185.177 (Hostinger US, PTR srv1741376.hstgr.cloud) |
| Registrar | Registrar.eu / Openprovider |
| Domain created | 2026-06-08 (3 days before contact) |
| Registration email | (redacted in public copy) |
| Data relay | EmailJS account IDs found in the page code |
| Impersonated brand | a real Web3 gaming studio |
| Delivery | unsolicited LinkedIn message, "Senior Talent Manager" |

## How the offer looked

Around 150,000 USD/year for "5-10 hours per month", senior advisory role, crypto/Web3 framing, with a
"book a call" link. Classic "too good, borrow a real brand, link goes elsewhere" pattern.

## Reported to

Web host, backend host, registrar, the email relay (via web form), the impersonated brand (via web
form / Discord), and the anti-phishing feeds (Google Safe Browsing, PhishTank, Netcraft, Microsoft,
APWG, FBI IC3).

## Notes for future cases

- The backend was named "device-lock", a tell for the "install our app for the interview" malware stage.
- Three report addresses guessed for product companies bounced; their web forms were the right channel.
- A real engineer shared the username in the registration email. That is a coincidence and was NOT
  treated as the scammer. Never accuse on a username match.
