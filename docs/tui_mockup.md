# TUI Mockup

Minimal two-pane terminal user interface consisting of an unlabeled conversation view and a bottom input box.

```text
+------------------------------------------------------------------------------+
|                                                                              |
|  System: Initializing...                                                     |
|                                                                              |
|  Agent: Ready. What are we building today?                                   |
|                                                                              |
|  You: I need a simple Ruby class for a REST API client.                      |
|                                                                              |
|  Agent: Okay. I have scaffolded a base file.                                 |
|  Let's begin. Which endpoints do you need first?                             |
|                                                                              |
|                                                                              |
+------------------------------------------------------------------------------+

+------------------------------------------------------------------------------+
|  > I need a Users endpoint with basic CRUD. █                                |
+------------------------------------------------------------------------------+
```

## Layout Specification

1. **Conversation View (Top Widget)**
   - **Dimensions:** Fills remaining vertical terminal space (`rows - input_height - gap`).
   - **Chrome:** Full box border without header labels.
   - **Content:** Scrollable message log distinguishing `System`, `Agent`, and `You` prefixes, with automatic word-wrapping to inner box width.

2. **Input Field (Bottom Widget)**
   - **Dimensions:** Fixed height (3 rows including top/bottom borders), full terminal width.
   - **Chrome:** Full box border without header labels (note: removes the `INPUT` label from the earlier draft for a clean, uniform look).
   - **Content:** Leading `> ` prompt, editable user text buffer, and block/bar cursor indicator.