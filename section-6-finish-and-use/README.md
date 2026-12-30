# Section 6: Finish and use it at work

[Previous: Section 5](../section-5-what-companies-add/README.md) · [Course home](../README.md)

In this section, you put your assistant live, check it one last time, and plan an agent for your own work.

## 6.1 Go live

**Lab: publish the chat, and switch it off**

1. Open your project, and open **When chat message received**. Turn on **Make Chat Publicly Available**.
2. Keep the mode **Hosted Chat**. Set **Authentication** to **n8n User Auth**, so that only people who are signed in to your n8n can open it.
3. Change **Initial Message(s)** to `Hello! This is the Marigold Cabs assistant. How can I help you with your booking?`
4. Close the box, and click **Publish**. Type a version name, and click **Publish** again.
5. Open the **Chat URL** in a new tab. The first time, n8n asks for permission to run the workflow with your sign-in. Click **Allow access**. Then ask about booking 104.
6. In n8n, open the **Executions** tab and look at the log of your message.
7. Click the arrow beside **Published**, and unpublish the workflow.

**Done when:** the chat page answered you, and it stopped working after you unpublished it.

> **Don't use this version with real customers.** The approve button appears in the same chat, so customers could approve their own request. In a real company, the request goes to the support team, and the customer signs in first.

## 6.2 Final check

**Lab: run every test again**

1. Run all nine questions from [test-questions.csv](../files/test-questions.csv), and write down pass or fail.
2. Answer these six questions:

   - Is the job clear, in one or two sentences?
   - Does the agent have the right information, and is it up to date?
   - Do you know what each tool can change?
   - Does a person approve the risky steps?
   - Did you test it, and keep the results?
   - Do you know how to switch it off, and who does it?

**Done when:** all nine tests pass, and you can answer all six questions.

## 6.3 Your own agent

Start with a small task that happens often, is easy to check, and is easy to fix when it's wrong.

**Lab: plan one agent for your work**

1. Open [my-agent-plan.md](../files/my-agent-plan.md).
2. Check your task with the four points, and fill in the seven lines.

**Done when:** every line has an answer.

## 6.4 Next steps: save your project

When the trial ends and you don't upgrade, n8n deletes your workspace. After that, you can still [download your workflows](https://docs.n8n.io/deploy/use-n8n-cloud/download-workflows) for 90 days, but it's safer to save them now.

1. Open your workflow, and click **Export JSON** in the three-dot menu beside its name.
2. Open the **Data tables** tab, and click **Download CSV** in the three-dot menu of each table. In the window that opens, click **Download**.
3. Keep the files in a safe place.

You can import them again into a paid n8n account, or into [n8n on your own system](../run-n8n-locally.md).

**What to learn next.** First, build the small agent from your plan, and show people your project. Then connect one real tool, such as your email, with a practice account. After that, choose one topic to go deeper: RAG, MCP or a little Python.
