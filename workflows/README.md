# Workflows

| File | Use it when |
|---|---|
| `after-section-2.json` | You want to start at section 3 |
| `after-section-3.json` | You want to start at section 4 |
| `finished.json` | You want to see the finished assistant |
| `broken-assistant.json` | You do the repair lab in lecture 4.4 |
| `booking-reminder.json` | You want to see the finished lab of lecture 5.1 |
| `daily-summary.json` | You want to see the finished lab of lecture 5.2 |
| `two-agents.json` | You want to see the finished lab of lecture 5.4 |

## How to import a workflow

1. All files except `after-section-2.json` need the two data tables. Create them first, as shown in [lecture 3.1](../section-3-real-information/README.md#31-tools). Name them exactly `cab-bookings` and `company-rules`.
2. In n8n, click **Create workflow**.
3. Open the three-dot menu beside the workflow's name, click **Import JSON**, and choose the file.
4. If the workflow has an **OpenAI Chat Model** box, open it once. Choose your credential and check the model, as in [lecture 2.2](../section-2-first-agent/README.md#22-the-model).
5. If it has a chat, click **Open chat** and ask: `Where is my cab? My booking number is 104.`

The files don't contain any password or key.
