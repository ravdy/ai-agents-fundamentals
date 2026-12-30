# Section 5: What companies add next

[Previous: Section 4](../section-4-safe-and-reliable/README.md) · [Course home](../README.md) · [Next: Section 6](../section-6-finish-and-use/README.md)

In this section, you build three small extras beside your assistant, and you calculate the cost.

```mermaid
flowchart LR
    T["Schedule"] --> W["Workflow"]
    W --> B[("Bookings")]
    C["Customer<br/>chat app"] <--> A["Support agent"]
    A <-->|refund questions| F["Refund agent"]
    A <-->|MCP| X["Other company tools"]
    A --> B
```

## 5.1 Workflow or agent?

If the steps are always the same, use a fixed workflow. If the next step depends on what it finds, think about an agent.

**Lab: write a booking reminder without AI**

1. Create a new workflow with the name `Booking reminder`. For the first step, choose the manual trigger.
2. Add a **Data table** box that gets rows from `cab-bookings`. Add the condition `status` **Equals** `Driver assigned`, and turn on **Return All**.
3. Add an **Edit Fields** box. Add a field with the name `reminder`, and paste the text from [lecture-5.1-reminder.txt](../instructions/lecture-5.1-reminder.txt). The names in curly brackets are the columns of the table.
4. Click **Execute** at the bottom of the canvas, and open the last box.

**Done when:** you see a reminder for Yusuf, with the Science Museum, 7:00 PM and Victor.

**Your turn:** change the condition, and find the bookings that don't have a driver yet.

Finished file: [booking-reminder.json](../workflows/booking-reminder.json)

## 5.2 Triggers

A **trigger** starts a workflow. It can be a time, an event or a person.

**Lab: run a daily summary of bookings**

1. Create a new workflow with the name `Daily booking summary`. For the first step, choose the schedule trigger. Set **Trigger Interval** to **Days** and **Trigger at Hour** to **8am**.
2. Add an **AI Agent**. Under **Source for Prompt (User Message)**, choose **Define below**, and paste [lecture-5.2.txt](../instructions/lecture-5.2.txt).
3. Add the **OpenAI Chat Model**, as in lecture 2.2.
4. Add a **Data table Tool** with the description `Read all the cab bookings.` The operation is **Get**, and the table is `cab-bookings`. Turn on **Return All**. Rename it to `All bookings`.
5. Click **Execute** at the bottom of the canvas, and open the output of the agent.

**Done when:** the numbers in the summary match your table. Bookings 106, 107 and 108 don't have a driver. The summary may show the customers' names instead: Elena, Kofi and Mei.

The schedule works only after you click **Publish**. Unpublish the workflow when you don't need it, because every run uses credit.

Finished file: [daily-summary.json](../workflows/daily-summary.json)

## 5.3 MCP

**MCP** means Model Context Protocol. It's one common way to connect AI apps with tools and data. The system that offers the tools is the **MCP server**. The app that uses them is the **MCP client**.

There's no lab here. Before you connect a server in the future, ask three questions:

- Who runs this server, and do I trust them?
- What can its tools change?
- Do I need all of its tools?

## 5.4 More than one agent

Start with one agent. Split the work only when the jobs are very different, when one agent mixes them up, or when each job needs different access.

**Lab: add a refund helper**

1. Make a copy of your project: three-dot menu, then **Duplicate**.
2. Under the agent, click the plus below **Tool** and choose **AI Agent Tool**. Rename it to `Refund helper`.
3. As the description, type `Prepare a refund request for the support team. Give it the booking details and the reason of the customer.`
4. Beside **Prompt (User Message)**, click the small star button.
5. Under **Options**, add **System Message**, and paste [lecture-5.4-refund-helper.txt](../instructions/lecture-5.4-refund-helper.txt).
6. Connect an **OpenAI Chat Model** to the refund helper. Then connect a **Data table Tool** that reads `company-rules`, as in lecture 3.3. Name it `Refund rules`.
7. Open the main **AI Agent**, and replace its system message with [lecture-5.4-main-agent.txt](../instructions/lecture-5.4-main-agent.txt).
8. Ask: `I canceled booking 103. I want a refund.`

**Done when:** the log shows **Refund helper**, and the customer hears that a support person will decide.

Finished file: [two-agents.json](../workflows/two-agents.json). In section 6, we continue with the original assistant.

## 5.5 Cost

Cost is tokens in, plus tokens out, multiplied by the number of conversations. Then add the cost of the tool, and the time of the people who check and approve.

**Lab: estimate the cost of one month**

1. Ask your assistant two questions in one session. In the log, point at the token number of each answer. Add up **Prompt** (tokens in) and **Completion** (tokens out).
2. Open [cost-sheet.csv](../files/cost-sheet.csv) in a spreadsheet, and type your numbers.
3. Check today's prices on the [price page of the model](https://developers.openai.com/api/docs/models/gpt-5.4-mini).

**Done when:** you have a cost for one conversation and for one month. In the video, one conversation has about 2,500 tokens in and 100 tokens out. That costs about $0.0023, or about $7 for 3,000 conversations in a month.

An n8n plan also has a [limit on runs in one month](https://n8n.io/pricing). In our chat, every message is one run.
