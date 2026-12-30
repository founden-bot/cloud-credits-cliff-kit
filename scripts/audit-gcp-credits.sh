#!/usr/bin/env bash
# Read-only Google Cloud pre-bill credit cliff audit (makes zero changes)
# Source: https://startupperks.co/tools/cloud-credits-after-expiry?utm_source=github&utm_medium=cloud-cliff-kit&utm_campaign=post-credit-cloud
set -euo pipefail

echo "=== Active Google Cloud Billing Accounts ==="
gcloud billing accounts list

PRIMARY_BA=$(gcloud billing accounts list --filter="open=true" --format="value(name)" | head -n 1 || true)
if [ -n "$PRIMARY_BA" ]; then
  echo ""
  echo "=== Linked Projects on $PRIMARY_BA ==="
  gcloud billing projects list --billing-account="$PRIMARY_BA"
fi

echo ""
echo "Next steps before Day 0:"
echo "1. Open Google Cloud Console > Billing > Credits to confirm Year 1 vs Year 2 (20% coverage = 80% cash out of pocket)."
echo "2. If total prior GCP credits <= $5,000 and you have institutional funding, check Google Cloud Scale eligibility."
echo "3. If migrating all workloads off a GCP service, apply at https://cloud.google.com/exit-cloud before transferring data."
