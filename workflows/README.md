# Workflows

| File | Use it when |
|---|---|
| `after-section-2.json` | You want to start at section 3 |
| `after-section-3.json` | You want to start at section 4 |
| `finished.json` | You want to see the finished assistant |

## How to import a workflow

1. The last two files need the two data tables. Create them first, as shown in [lecture 3.1](../section-3-real-information/README.md#31-tools). Name them exactly `cab-bookings` and `company-rules`.
2. In n8n, click **Create workflow**.
3. Open the three-dot menu beside the workflow's name, and import the file.
4. Open the **OpenAI Chat Model** box once. Choose your credential and check the model, as in [lecture 2.2](../section-2-first-agent/README.md#22-the-model).
5. Click **Open chat** and ask: `Where is my cab? My booking number is 104.`

The files don't contain any password or key.
