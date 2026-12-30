# Section 2: Your first AI agent

[Previous: Section 1](../section-1-start-here/README.md) · [Course home](../README.md) · [Next: Section 3](../section-3-real-information/README.md)

At the end of this section, your assistant can hold a conversation. It can't see any bookings yet.

```mermaid
flowchart LR
    C["Customer<br/>chat app"] <--> A["AI agent"]
    A <--> M["AI model<br/>(LLM)"]
    A <--> S[("Memory<br/>recent messages")]
```

AI answers differ a little each time, so your wording won't be the same as in the video.

## 2.1 What is an AI agent?

An AI agent is an AI model that gets a goal, decides the next step, and uses tools to reach that goal. There is no lab.

| | Chatbot | AI agent |
|---|---|---|
| **Information** | Answers from what it already knows | Can look up the latest information |
| **Steps** | Gives one reply | Can take several steps before it replies |
| **Action** | Tells you how to cancel your cab | Can cancel it for you, after a person approves |

## 2.2 The model

The model, or **LLM** (Large Language Model), reads the message and writes the answer.

You don't need to create a model. AI companies build the models, and n8n connects to one of them. The credit in your free trial pays for it.

**Lab: build your first AI chat**

1. Open `Cab support assistant` and click **Add first step…**
2. Choose **On chat message**, then close the panel.
3. Click the plus beside the box. Search for `AI Agent` and choose the first result. Close the panel.
4. Under the agent, click the plus below **Chat Model** and choose **OpenAI Chat Model**.
5. Check the credential. **Gateway credits** is already selected. This is the AI credit in your trial.
6. n8n starts with a bigger model, such as **gpt-6.1-terra**. Change it to **gpt-5.4-mini**, or to another small model if it isn't in your list. Close the panel.
7. Click **Open chat** and type: `My cab is 20 minutes late. What should I do?`

**Done when:** you get a general answer.

## 2.3 Instructions

A **prompt** is the message that a customer types. The **system message** has your instructions, and the agent gets them with every message.

**Lab: give the agent a job**

1. Open the **AI Agent** box.
2. Under **Options**, click **Add Option** and choose **System Message**.
3. Delete the text that is there. Paste the text from [lecture-2.3.txt](../instructions/lecture-2.3.txt).
4. Close the box, open the chat, and try these messages:
   - `My cab is 20 minutes late. What should I do?`
   - `Write a poem about the sea.`
   - `Where is my cab? My booking number is 104.`

**Done when:** it answers shortly, stays on bookings, and says that it can't see booking 104.

**Your turn:** change the line about style, and ask the first question again.

## 2.4 Tokens

A model reads small pieces of text, called **tokens**. You pay for the tokens that go in and the tokens that come out.

**Lab: read the token count**

1. Ask a short question in the chat.
2. In the log beside the chat, click **OpenAI Chat Model**. You see the total number of tokens. Point at it to see **Prompt** (tokens in) and **Completion** (tokens out).
3. Send a much longer message and compare the numbers.

**Done when:** you see that the longer message uses more tokens.

## 2.5 Context

The **context** is everything the model can see for one answer.

**Lab: find out why it forgets**

1. Type `Hi, my booking number is 104.`
2. Then type `What is my booking number?` It doesn't know.
3. Now type both in one message: `My booking number is 104. What is my booking number?`

**Done when:** it answers 104 only when the number is in the same message.

## 2.6 Memory

**Memory** adds the recent messages to the context.

**Lab: add memory**

1. Under the agent, click the plus below **Memory** and choose **Simple Memory**.
2. Leave **Context Window Length** at 5, and close the panel.
3. Repeat steps 1 and 2 from lecture 2.5. Now it remembers.
4. Click the reset arrow beside **Session** to start a new conversation, and ask again.

**Done when:** it remembers in the same session, and forgets in a new one.

If something doesn't work, compare it with [after-section-2.json](../workflows/README.md).
