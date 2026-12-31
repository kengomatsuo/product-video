---
paths:
  - "skills/**"
---

**A skill follows Anthropic's authoring rules (https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices), and `skill-lint.ts` in agent-skills/scripts checks the checkable ones (the house's PostToolUse hook runs it after each edit of a skill's markdown): body under 500 lines, `## Contents` on any reference file over 100 lines, every reference linked straight from `SKILL.md`.** For the judgment rules, such as a description that opens with when to use it and then says what it does, run `/claude-api prompt-audit` on the skill.
