# Section 5: What companies add next

[Previous: Section 4](../section-4-safe-and-reliable/README.md) · [Course home](../README.md) · [Next: Section 6](../section-6-finish-and-use/README.md)

> This page shows the plan. The detailed steps and files will be added with each lecture.

| Lecture | Main idea | Lab |
|---|---|---|
| 5.1 Workflow or agent? | If the steps are always the same, use a fixed workflow. If the next step depends on what it finds, consider an agent | Send a booking reminder without AI |
| 5.2 Triggers | A schedule or an event can start the work, not only a person | Run a daily summary of bookings |
| 5.3 MCP | Model Context Protocol. One common way to connect AI apps with tools and data | None. We only see where it fits |
| 5.4 More than one agent | Split the work only when one agent has too many different jobs | Add a second agent for refund questions |
| 5.5 Cost | Tokens in, plus tokens out, multiplied by the number of conversations | Estimate the cost of one month |

```mermaid
flowchart LR
    T["Schedule"] --> W["Workflow"]
    W --> B[("Bookings")]
    C["Customer<br/>chat app"] <--> A["Support agent"]
    A <-->|refund questions| F["Refund agent"]
    A <-->|MCP| X["Other company tools"]
    A --> B
```
