# AI Agents Fundamentals

Build your first AI agent, step by step, without writing code.

This repository has the steps, sample files and workflows for the course. Keep it open while you watch the lectures.

- **Level:** beginner. You don't need programming knowledge.
- **Video:** about one and a half hours, in 29 short lectures.
- **Practice:** most lectures have a hands-on lab.
- **Tool:** [n8n](https://n8n.io), with its free 14-day trial.

## What you will build

You will build a support assistant for **Marigold Cabs**, a small cab booking company. We made up the company, the customers and the bookings for this course.

The assistant can:

- answer "Where is my cab?" by looking up the booking
- explain the company's rules, such as the cancellation fee
- cancel a booking, but only after a person approves it

```mermaid
flowchart LR
    C["Customer<br/>chat app"] <--> A["AI agent<br/>in n8n"]
    A <--> M["AI model<br/>(LLM)"]
    A <--> S[("Memory<br/>recent messages")]
    A -->|look up| B[("Bookings")]
    A -->|look up| R[("Company rules")]
    A -->|wants to cancel| P["Support person<br/>approves or declines"]
    P -->|approved| B
```

## Before you start

You need two things: the course files, and an n8n account.

### 1. Get the course files

**If you have a GitHub account: fork it, then clone your copy**

1. At the top of this GitHub page, click **Fork**, and then **Create fork**. Now you have a copy of this repository in your own account.
2. Clone your copy. Replace `YOUR-ACCOUNT` with your GitHub name:

   ```sh
   git clone https://github.com/YOUR-ACCOUNT/ai-agents-fundamentals.git
   ```

You can keep your own work in your copy. If the course files change later, click **Sync fork** on the page of your copy.

**If you don't have a GitHub account: download the files**

1. Click the green **Code** button.
2. Choose **Download ZIP**.
3. Unzip the file.

**Extra: download with a script**

If you're comfortable with a terminal, you can also run one of these. It downloads everything into a new folder named `ai-agents-fundamentals`.

Mac or Linux:

```sh
curl -fsSLO https://raw.githubusercontent.com/ravdy/ai-agents-fundamentals/main/scripts/get-course-files.sh
sh get-course-files.sh
```

Windows PowerShell:

```powershell
Invoke-WebRequest https://raw.githubusercontent.com/ravdy/ai-agents-fundamentals/main/scripts/get-course-files.ps1 -OutFile get-course-files.ps1
powershell -ExecutionPolicy Bypass -File .\get-course-files.ps1
```

### 2. Create your n8n account

Lecture 1.4 shows this step by step. You don't need a credit card.

> **n8n gives you a 14-day trial period.** If you complete the course within the trial period, the free trial account is enough. If you keep one weekend free, you can finish the whole course, including the labs.

When the trial ends and you don't upgrade, n8n deletes your workspace. Lecture 6.4 shows how to save your work first.

Would you like to run n8n on your own system instead? See [Run n8n locally](run-n8n-locally.md). It takes more work, and you need your own AI key.

## Course contents

### [Section 1: Start here](section-1-start-here/README.md)

| Lecture | What you learn | Lab |
|---|---|---|
| 1.1 Welcome | What the course covers | |
| 1.2 Our project | What we build, and its architecture | |
| 1.3 What you need | Account, course files and time | Get the files |
| 1.4 Set up n8n | Workflow, canvas and node | Create your account and project |

### [Section 2: Your first AI agent](section-2-first-agent/README.md)

| Lecture | What you learn | Lab |
|---|---|---|
| 2.1 What is an AI agent? | Agent compared with a chatbot | |
| 2.2 The model | LLM, the brain of the agent | Build your first AI chat |
| 2.3 Instructions | Prompt and system message | Give the agent a job |
| 2.4 Tokens | How a model reads, and what you pay for | Read the token count |
| 2.5 Context | What the model can see | Find out why it forgets |
| 2.6 Memory | Keeping the conversation | Add memory |

### [Section 3: Connect it to real information](section-3-real-information/README.md)

| Lecture | What you learn | Lab |
|---|---|---|
| 3.1 Tools | Letting the agent look things up | Connect the bookings |
| 3.2 The agent loop | Think, act, check, repeat | Follow one question in the log |
| 3.3 Company knowledge | RAG: look it up, then answer | Connect the company rules |
| 3.4 Wrong answers | Hallucinations, and how to reduce them | Teach it to say "I don't know" |
| 3.5 Taking action | Tools that change something | Let it cancel a booking |

### [Section 4: Make it safe and reliable](section-4-safe-and-reliable/README.md)

| Lecture | What you learn | Lab |
|---|---|---|
| 4.1 Limits | Guardrails: only the access it needs | Check what each tool can do |
| 4.2 Human approval | A person decides the risky steps | Approve each cancellation |
| 4.3 Testing | Normal, missing and conflicting cases | Run nine test questions |
| 4.4 Fixing problems | Finding the cause in the log | Repair a broken assistant |
| 4.5 Security | Private data and prompt injection | Try to trick your assistant |

### [Section 5: What companies add next](section-5-what-companies-add/README.md)

| Lecture | What you learn | Lab |
|---|---|---|
| 5.1 Workflow or agent? | When a fixed rule is better | Write a booking reminder without AI |
| 5.2 Triggers | Starting work without a person | Run a daily summary of bookings |
| 5.3 MCP | One common plug for tools | |
| 5.4 More than one agent | When to split the work | Add a second agent for refund questions |
| 5.5 Cost | What one conversation costs | Estimate one month |

### [Section 6: Finish and use it at work](section-6-finish-and-use/README.md)

| Lecture | What you learn | Lab |
|---|---|---|
| 6.1 Go live | Publishing, and switching it off | Publish the chat |
| 6.2 Final check | Reviewing the whole project | Run every test again |
| 6.3 Your own agent | Choosing a good first task | Plan an agent for your work |
| 6.4 Next steps | What to learn next | Save your project |

## What is in this repository

| Folder | What it has |
|---|---|
| `section-1-…` to `section-6-…` | The steps for every lecture |
| `files/` | Sample bookings, company rules, test questions, a cost sheet and a plan for your own agent |
| `instructions/` | The agent's instructions for each lecture, ready to copy |
| `workflows/` | The finished assistant, a copy after sections 2 and 3, and the lab files for sections 4 and 5 |
| `scripts/` | Scripts that download the course files |

**Stuck?** Import the workflow for the section before yours, and continue from there. [How to import a workflow](workflows/README.md)

## Practice safely

- Use only the sample files. Don't put real customer or company information into a practice project.
- Never put a password or an API key into a file that you share.

n8n changes its screens from time to time, so a button may have a slightly different name. These steps were checked with n8n 3.7.
