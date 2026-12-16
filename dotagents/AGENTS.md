# AGENTS.md

Guidelines for coding agents working in this repository.


## Search

Search for infomation in English and Chinese.
Use fire-crawl, internal web-search tool, cito (for paper), exa or web-search specific tool. NEVER use curl for search.


## Simplification

After finishing a change, do a pass over the diff and look for simplification opportunities that result in net less code.

- Avoid overdefensive validations for conditions that are already asserted earlier or that would produce acceptable errors downstream.
- Avoid overly generalized functions and small one-time-use helpers.
- Avoid tests that are redundant or not valuable enough.

There may be nothing to simplify. If so, just say so.

## Incremental commits

Break work down into incremental commits that build on top of each other.

- Don't make commits too small, but don't make one mega commit either.
- Each commit should ship a coherent, reviewable piece of incremental work.

## API and documentation

Do an API and documentation pass (inline) over the whole diff.

- Document everything in the idiomatic style of the language, as if it were going to be released as public developer documentation.
- Aim for high quality, readable, well explained documentation that is not complicated.
- Avoid em dashes, overuse of semicolons, and jargon.
- Make sure all new or changed names (variables, functions, classes, etc.) are idiomatic for the language.

## Handoffs

When a plan is agreed on and I ask for a handoff, write a handoff prompt for another highly capable, trusted agent as a Markdown artifact. I will copy and paste it myself.

- Don't be overly defensive. Trust the receiving agent.
- Include the context and decisions it needs, not step-by-step micromanagement.
