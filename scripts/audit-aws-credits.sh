#!/usr/bin/env bash
# Read-only AWS pre-bill credit cliff audit (makes zero changes)
# Source: https://startupperks.co/tools/cloud-credits-after-expiry?utm_source=github&utm_medium=cloud-cliff-kit&utm_campaign=post-credit-cloud
set -euo pipefail

START_DATE=$(date -u -v-30d +%Y-%m-%d 2>/dev/null || date -u -d "30 days ago" +%Y-%m-%d)
END_DATE=$(date -u +%Y-%m-%d)

echo "=== AWS Last-30-Day Spend by Service ($START_DATE to $END_DATE) ==="
aws ce get-cost-and-usage \
  --time-period "Start=${START_DATE},End=${END_DATE}" \
  --granularity MONTHLY \
  --metrics "UnblendedCost" \
  --group-by Type=DIMENSION,Key=SERVICE \
  --output table

echo ""
echo "=== Active AWS Budgets ==="
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
aws budgets describe-budgets --account-id "$ACCOUNT_ID" --output table || echo "No AWS Budgets configured yet."

echo ""
echo "Next steps before Day 0:"
echo "1. Open AWS Billing and Cost Management > Credits to verify exact remaining balance and expiry date."
echo "2. If prior AWS credits < $25,000, run https://startupperks.co/aws-credits-check and apply 45+ days early."
echo "3. Never buy upfront Savings Plans while Activate credits remain; activate on Day 1 after expiry."
