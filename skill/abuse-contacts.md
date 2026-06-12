# Abuse contacts reference

The verified-address rule: hosts and registrars honor `abuse@<provider>` (RFC 2142). Product
companies (brand owners, SaaS relays) often hide their address - use their **web form**, not a guess.
Confirm an address resolves before relying on it; a 550 bounce wastes the report.

## Reliable email channels (hosts / registrars / feeds)

| Provider | Abuse contact | Notes |
|---|---|---|
| Hostinger | abuse@hostinger.com | web hosting / VPS |
| Render | abuse@render.com | also a Trust & Safety form |
| Cloudflare | https://abuse.cloudflare.com/ | web form only |
| Vercel | security@vercel.com / abuse form | |
| Netlify | abuse@netlify.com | |
| AWS | abuse@amazonaws.com | |
| DigitalOcean | abuse@digitalocean.com | |
| GoDaddy registrar | abuse@godaddy.com | |
| Namecheap registrar | abuse@namecheap.com | |
| Registrar.eu / Openprovider | abuse@registrar.eu | |
| Generic registrar | look up "Registrar Abuse Contact Email" in WHOIS | always present |

## Anti-phishing feeds (block the URL in browsers / feed law enforcement)

| Target | Where |
|---|---|
| Google Safe Browsing (Chrome, Android) | https://safebrowsing.google.com/safebrowsing/report_phish/ |
| Microsoft SmartScreen (Edge, Windows) | https://www.microsoft.com/en-us/wdsi/support/report-unsafe-site |
| PhishTank | https://phishtank.org/ |
| Netcraft | https://report.netcraft.com/report |
| APWG | reportphishing@apwg.org |
| FBI IC3 (US / crypto / cross-border) | https://www.ic3.gov/ |
| Croatia NCERT | incident@cert.hr |

## Product companies that obfuscate contacts - use the web form

| Company | Channel |
|---|---|
| EmailJS | https://www.emailjs.com/contact-us/ (backup: X @EmailJS_com) |
| LinkedIn (report a message/profile) | in-product: ... -> Report -> Scam/phishing |
| A brand being impersonated | their site "Contact Us" form + Discord + X DM. Do NOT guess legal@/support@. |

## Standard addresses worth trying (RFC 2142), then verify they resolve

`abuse@`, `security@`, `postmaster@` at the provider domain. If it bounces, switch to the web form.
