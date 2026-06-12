# scam-takedown

A small, open toolkit for turning a scam message into a set of abuse reports that takes the
scammer's website offline.

Scammers rent everything they use: a domain name, a web host, a backend server, an email service.
None of it is theirs. This toolkit helps you find out **which companies** are providing those
pieces, and report the scam to each of them so they pull the plug. You are not attacking anyone -
you are filing complaints with the providers, the same way you would report a fake listing.

It is built as a [Claude Code](https://claude.com/claude-code) skill, but everything here is a plain
shell script and plain text templates. You can use it by hand, without any AI.

## What it does

1. **Saves the evidence** - screenshots and the message, before anything rotates.
2. **Looks up the public records** - who registered the domain, when, on which host, with which
   backend. All of it is public information; the script only reads, it never logs in or attacks.
3. **Builds a fact sheet** - the "indicators": the domain, the host, the IP, the registrar, the
   registration email, and so on.
4. **Tells you who to report to** - the host's abuse team, the registrar, the backend provider, the
   browser blocklists (Google Safe Browsing, PhishTank, Microsoft, Netcraft), and the brand the
   scammer is pretending to be.
5. **Fills in the report emails** for you from the fact sheet.

## What it will not do

- It does not hack, attack, or break into anything. It only reads public records and public pages.
- It does not fight back by flooding the scammer's forms with fake data.
- It does not accuse a real person just because they happen to share a username with a throwaway
  email. Coincidences are excluded on purpose.

Fighting back illegally would put **you** at risk and is not how scams get taken down. The hosting
company pulling the plug is what works.

## Quick start

```bash
# 1. look up the scam domain (read-only)
./skill/recon.sh badsite.example ./out

# 2. read ./out/recon.txt and fill the templates in ./skill/templates/
# 3. send the reports, host first. See ./skill/abuse-contacts.md for where.
```

## Use it as a Claude skill

You can hand the whole process to [Claude Code](https://claude.com/claude-code) and just describe the
scam, instead of running the steps yourself.

**Claude Code (terminal):**

```bash
git clone https://github.com/mmucko/scam-takedown
mkdir -p ~/.claude/skills
cp -r scam-takedown/skill ~/.claude/skills/scam-takedown
```

Restart Claude Code, then type `/scam-takedown`, or just paste the scam message and ask Claude to look
into it. Claude runs the lookups, builds the fact sheet, and drafts the reports for you to review and send.

**Claude apps (claude.ai):** start a Project and upload the files from `skill/`, then paste the scam
message into the chat.

**By hand, no AI:** run `skill/recon.sh <domain>` yourself and fill in the templates in `skill/templates/`.

## Files

| Path | What it is |
|---|---|
| `skill/SKILL.md` | The full playbook, step by step |
| `skill/recon.sh` | The read-only lookup script |
| `skill/abuse-contacts.md` | Where to report each layer |
| `skill/templates/` | Fill-in-the-blank report emails |
| `examples/` | A real (redacted) case this was built from |

## One hard-won lesson

Do not guess a company's abuse email. Web hosts and domain registrars reliably answer `abuse@theirdomain`.
But product companies often hide their address - if you guess `legal@` or `support@`, your report
bounces and is never read. For those, use their official **contact form**. The toolkit reminds you of
this at every step.

## License

MIT. Use it, change it, share it.
