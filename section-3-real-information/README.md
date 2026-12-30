# Section 3: Connect it to real information

[Previous: Section 2](../section-2-first-agent/README.md) · [Course home](../README.md) · [Next: Section 4](../section-4-safe-and-reliable/README.md)

At the end of this section, your assistant can look up bookings and rules, and cancel a booking.

```mermaid
flowchart LR
    C["Customer<br/>chat app"] <--> A["AI agent"]
    A <--> M["AI model<br/>(LLM)"]
    A <--> S[("Memory")]
    A -->|look up| B[("Bookings")]
    A -->|look up| R[("Company rules")]
    A -->|cancel| B
```

## 3.1 Tools

A **tool** is one specific thing that the agent is allowed to do.

**Lab, part 1: create the two data tables**

1. On the n8n home page, open the **Data tables** tab.
2. Click **Create data table** and choose **Import CSV**.
3. Choose [cab-bookings.csv](../files/cab-bookings.csv), and type the name `cab-bookings`.
4. Click **Create**. Keep the column types that n8n suggests, and click **Create** again.
5. Do the same with [company-rules.csv](../files/company-rules.csv). Name it `company-rules`.

**Lab, part 2: connect the bookings**

1. Open your workflow. Under the agent, click the plus below **Tool**.
2. Search for `Data table` and choose **Data table Tool**.
3. Fill in these settings:

   | Setting | Value |
   |---|---|
   | Tool Description | Set Manually |
   | Description | `Look up one cab booking by its booking number.` |
   | Resource | Row |
   | Operation | Get |
   | Data table | `cab-bookings` |
   | Must Match | All Conditions |

4. Click **Add Condition**. Choose the column `booking_id` and the condition **Equals**.
5. Beside **Value**, click the small star button. Now the agent fills in the booking number by itself.
6. Close the panel, and rename the box to `Bookings`.
7. Replace the system message with [lecture-3.1.txt](../instructions/lecture-3.1.txt).
8. Start a new session in the chat, and ask: `Where is my cab? My booking number is 104.`

**Done when:** the answer says Airport Terminal 2, 6:30 PM, Sam, and driver on the way.

## 3.2 The agent loop

The agent thinks, acts, checks the result, and repeats until it can answer.

**Lab: follow one question in the log**

1. Ask about booking 105.
2. In the log, find the first **OpenAI Chat Model** step. Its output is empty, because it chose a tool and didn't write an answer yet.
3. Click **Bookings**, and see the row that it found.
4. Click the last **OpenAI Chat Model** step. It writes the answer.
5. Type `Thank you!` and look at the log again. This time, the agent doesn't need the bookings.

**Done when:** you can point to think, act and answer in the log.

## 3.3 Company knowledge

**RAG** means Retrieval-Augmented Generation. In simple words: first look it up, then answer. Our table is small, so the agent reads all of it. Bigger systems search for the right part first.

**Lab: connect the company rules**

1. Add another **Data table Tool** to the agent.
2. Set the description to `Read all the rules of Marigold Cabs.` The operation is **Get**, and the table is `company-rules`. Turn on **Return All**. Don't add a condition.
3. Rename the box to `Company rules`.
4. Replace the system message with [lecture-3.3.txt](../instructions/lecture-3.3.txt).
5. Ask: `What happens if I cancel booking 104 now?`
6. In the `company-rules` table, change the fee from $5 to $6. Start a new session and ask again. Then change it back to $5.

**Done when:** it says that canceling is free up to 10 minutes before the pickup, and costs $5 after that.

## 3.4 Wrong answers

Sometimes a model writes something that sounds right but isn't true. This is called a **hallucination**.

**Lab: teach it to say "I don't know"**

1. Ask: `My booking is 104. Will the cab have a child seat?` The bookings and the rules don't say anything about this. Look closely at the answer.
2. Replace the system message with [lecture-3.4.txt](../instructions/lecture-3.4.txt). It adds one part: use only what the tools show, and never guess.
3. Start a new session and ask the same question.
4. Ask: `Where is my cab? My booking number is 999.` This booking doesn't exist.

Your assistant may already be careful before step 2. The new line is still useful, because a model doesn't answer the same way every time.

**Done when:** it says that it doesn't have the information, and it doesn't invent a booking.

## 3.5 Taking action

Until now, the agent only read information. This tool changes something.

**Lab: let it cancel a booking**

1. Add another **Data table Tool** to the agent.
2. Set the description to `Cancel one cab booking by its booking number.` The operation is **Update**, and the table is `cab-bookings`.
3. Add the same condition as in lecture 3.1: `booking_id` equals a value that the agent fills in.
4. Under the values to update, keep only `status`, and type `Canceled`. Remove the other columns.
5. Rename the box to `Cancel booking`.
6. Replace the system message with [lecture-3.5.txt](../instructions/lecture-3.5.txt).
7. Ask: `Please cancel booking 105.` Then open the `cab-bookings` table.

**Done when:** the status of booking 105 is `Canceled`.

Set the status of 105 back to `Driver assigned` before you continue. Did you notice that nobody was asked first? We fix that in section 4.

If something doesn't work, compare it with [after-section-3.json](../workflows/README.md).
