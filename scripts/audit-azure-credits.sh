#!/usr/bin/env bash
# Read-only Microsoft Azure pre-bill credit cliff audit (makes zero changes)
# Source: https://startupperks.co/tools/cloud-credits-after-expiry?utm_source=github&utm_medium=cloud-cliff-kit&utm_campaign=post-credit-cloud
set -euo pipefail

echo "=== Active Azure Subscriptions ==="
az account list --output table

echo ""
echo "=== Active Azure Budgets ==="
az consumption budget list --output table || echo "No Azure budgets configured yet."

echo ""
echo "Next steps before Day 0:"
echo "1. Open Azure Portal > Cost Management + Billing > Payment methods to check Sponsorship expiry."
echo "2. Check Founders Hub milestone progression (up to $150K) or investor referral code before pay-as-you-go conversion."
echo "3. Remember Azure credits exclude Marketplace, third-party AI models (such as Anthropic Claude), and Savings Plans upfront."
