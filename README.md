# InnerG Intel Creative Toolkit

A five-skill Codex toolkit for graphic designers, brand designers, website designers, Canva designers, and creative freelancers who need a repeatable system for finding clients and turning those leads into paid work.

## Toolkit Flow

1. **Creative Client Finder**  
   Find local businesses that may need logos, flyers, menus, websites, social graphics, booking pages, or brand cleanup.

2. **Creative Outreach Writer**  
   Turn lead notes into DMs, SMS messages, emails, follow-ups, and offer angles.

3. **Brand Audit Snapshot**  
   Create quick brand and website audit notes that give the designer a useful reason to reach out.

4. **Creative Offer Builder**  
   Package the opportunity into starter, core, and premium offers with scope, pricing guidance, CTA, and upsells.

5. **Creative Follow-Up Tracker**  
   Track lead stage, priority, next action, due date, next message, payment status, and project status.

## Install All Skills

For a Codex user, the simplest path is to paste one of the prompts in [docs/codex-prompts.md](docs/codex-prompts.md) after the skills are installed.

For a technical install, run:

```bash
bash scripts/install_all.sh
```

This clones or updates each skill repo, then installs the skill folders into:

```text
~/.codex/skills
```

## Repos

- https://github.com/innergclaw/innergintel-creative-client-finder-skill
- https://github.com/innergclaw/innergintel-creative-outreach-writer-skill
- https://github.com/innergclaw/innergintel-brand-audit-snapshot-skill
- https://github.com/innergclaw/innergintel-creative-offer-builder-skill
- https://github.com/innergclaw/innergintel-creative-follow-up-tracker-skill

## Example End-to-End Prompt

```text
Use the InnerG Intel creative toolkit to find 20 salons near Philadelphia that need design help.
Score them, write outreach, create a quick audit for the top 5, build offers, and give me a follow-up tracker.
```

More copy/paste prompts are in [docs/codex-prompts.md](docs/codex-prompts.md).

## Operating Rule

The toolkit should move in this order:

```text
Lead -> Outreach -> Audit -> Offer -> Follow-up
```

Do not skip follow-up tracking. That is where paid work gets lost.
