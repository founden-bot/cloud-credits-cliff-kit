# Cloud Credits Cliff Kit (2027)

Read-only CLI audit scripts, free data-transfer waiver templates, and verified prior-credit rules for **existing cloud customers** about to exhaust their first AWS, Google Cloud, Microsoft Azure, or DigitalOcean/PaaS startup credit award.

Interactive planner (zero signup, 100% local in browser):
**https://startupperks.co/tools/cloud-credits-after-expiry?utm_source=github&utm_medium=cloud-cliff-kit&utm_campaign=post-credit-cloud**

Full 2027 breakdown & savings math:
**https://startupperks.co/blog/cloud-credits-running-out-next-savings-2027?utm_source=github&utm_medium=cloud-cliff-kit&utm_campaign=post-credit-cloud**

---

## Prior-Credit Rules & Next-Saving Matrix (Verified Dec 2026)

| Current cloud & prior award | Same-cloud top-up open? | Key provider rule | First move before Day 0 |
| --- | --- | --- | --- |
| **AWS ($200 to $10K prior)** | Yes (net difference) | AWS Activate allows a second application for a larger tier; Clowdey requires under $25K prior AWS credits | Run [AWS Credits Check](https://startupperks.co/aws-credits-check?utm_source=github&utm_medium=cloud-cliff-kit&utm_campaign=post-credit-cloud), apply 45+ days early |
| **AWS ($25K+ prior)** | Only with VC $100K Org ID | Clowdey is closed at $25K+ prior AWS; AWS never extends expiring credits | Buy 1-yr No-Upfront Savings Plan on Day 1 (never before expiry) + offload egress/GPUs/logs |
| **Google Cloud ($300 to $2K)** | Yes, if funded (<= $5K cap) | Scale requires institutional funding and <= $5,000 prior GCP credits | Apply for Scale; bootstrapped teams open AWS or flat-rate compute bridges |
| **Google Cloud Scale (Year 2)** | 20% co-pay only (80% cash) | Year 2 covers 20% up to $100K (you pay 80% cash immediately) | Combine 1-yr CUDs + fresh second-cloud AWS credits + GPU/egress offloads |
| **Microsoft Azure Founders Hub** | Next milestone up to $150K | Auto-converts to pay-as-you-go; excludes 3P AI (Claude) & Savings Plans | Unlock next milestone or investor code before conversion day |
| **DigitalOcean Hatch / PaaS** | Usually one-time only | Does not count against AWS, GCP, or Azure prior-credit caps | Open first hyperscaler credit door or $250-$300 compute bridge credits |

---

## What Is Included in This Repo

- `scripts/audit-aws-credits.sh` - Read-only AWS Cost Explorer + Budgets breakdown (last 30 days by service)
- `scripts/audit-gcp-credits.sh` - Read-only `gcloud` billing account & project check + Year-2 20% taper reminder
- `scripts/audit-azure-credits.sh` - Read-only `az` subscription & budget check
- `templates/aws-free-dto-waiver-ticket.md` - Copy-paste AWS Support request for the Free Data Transfer Out waiver when migrating workloads off AWS
- `templates/gcp-exit-cloud-checklist.md` - Pre-migration checklist for Google Cloud free exit data transfer (`cloud.google.com/exit-cloud`)

---

## Critical Timing Trap: Never Buy Upfront Savings Plans While Credits Remain

Both AWS Activate Credits and Microsoft for Startups Azure Credits explicitly exclude upfront fees for Savings Plans and Reserved Instances. Buying an upfront commitment while credits remain bills cash immediately instead of letting credits absorb on-demand usage. Size your 1-year No-Upfront commitment two weeks before expiry and activate it on **Day 1 after credits end**.

---

## Machine-Readable Feed, Embed Widget & MCP Server

- **Live JSON Feed (CC BY 4.0):** `https://startupperks.co/api/feeds/cloud-credits-after-expiry`
- **Zero-Signup Embed Widget:** `https://startupperks.co/embed/cloud-credits-after-expiry`
- **Remote MCP Server (Claude, ChatGPT, Cursor, Codex):** `https://startupperks.co/mcp` -> tool `plan_post_credit_cloud_savings`

## License

MIT for scripts and templates; verified program data CC BY 4.0 via [StartupPerks](https://startupperks.co/tools/cloud-credits-after-expiry?utm_source=github&utm_medium=cloud-cliff-kit&utm_campaign=post-credit-cloud).
