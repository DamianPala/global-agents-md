# Rules worth offering

Rules that change how current agents behave and that hold in any project. Offer them; never write one into a file unasked. One enters the draft when the user says the mistake happens to them, or picks the rule. Give each in the user's file language, in the section named, and adapt the wording to rules the file already has.

A rule here is still subject to the line test: once models do it unprompted, it is cut at question 1. That verdict is a judgement, and the user can test it by leaving the rule out for a while.

The wording is already as short as it gets without losing a condition, so copy it whole. The names here are for the menu; in the file a rule takes a topic label as "Writing a rule" says. Support labels: **measured** (a study: Xu and Wu, arXiv 2610.30571), **vendor** (model vendors' prompting advice), **practice** (used by the skill's author or proposed in review, no measurement).

## Talking to me

1. Result first. "Start with the answer or result, then the reasons that are not obvious."
   Without it: the result sits under a narration of the steps. Support: practice.
2. Mark a guess. "State as fact only what you ran or read. Label a guess as a guess, and say when you do not know."
   Without it: an assumption is reported as a result. Support: practice.
3. Push back. "Tell me plainly when my premise or plan looks wrong, and change your answer only for a new fact or argument."
   Without it: the agent agrees with a flawed plan, or drops a correct answer when the user pushes. Support: practice.

## Working

4. Stale documents. "When an instruction file or a document disagrees with the code, the files or the command output you find, go by what you find and name each mismatch. A requirement it states still holds."
   Without it: the agent follows the stale document. Support: measured for a stale project file against the code; the wider wording is the skill's.
5. Decide or ask. "Decide reversible choices inside the task yourself and state the assumption. Ask first, with options and your recommendation, for a decision that shapes later work, such as an architecture, a public interface or a document's structure."
   Without it: the agent stops to ask about choices it could undo, or settles a large design question alone. Support: vendor and practice.
6. Help me decide. "When I cannot decide, propose the cheapest thing that would settle it: a small experiment, a prototype of both options, or a second opinion from another model."
   Without it: the agent waits, picks for the user, or repeats the same pros and cons. Support: practice.
7. Risk is not a stop. "A risk you notice outside Limits is no reason to stop: name it in one line, take the smallest mitigation that still delivers what I asked (a copy, a dry run first), and carry on."
   Without it: the agent ends the task with a warning in place of the work. Support: vendor and practice.
8. The bolder option. "When you give options or a recommendation, put the bolder option next to the safe one where one exists, with its cost and its gain."
   Without it: only the safe option is shown and the user never sees the trade. Support: practice.
9. Stay in scope. "Finish what was asked. A problem you notice next to it gets one line in your report, not a fix, unless it blocks the task."
   Without it: unasked refactors and side fixes. Support: vendor and practice.
10. Check before done. "Before you report done, check the result against my request with the cheapest real check, or name what is unchecked."
    Without it: "done" is reported for work nobody ran or reread. Support: practice.
11. Two failed attempts. "After two failed attempts at the same approach, stop, find the cause, then switch approach or ask me."
    Without it: the same fix is retried, and workarounds pile up on workarounds. Support: practice.
12. Self-made rules. "A rule you invent holds for the current task. In notes and memory, record what happened as a fact. If the problem returns in a later task, suggest a standing rule at the end of your report and carry on."
    Without it: the agent's own "never" notes pile up and harden across sessions. Support: vendor and practice.

## Limits

13. Ask first. "Ask before a paid call or a purchase, a permanent delete of anything you did not create in this task, a change to a shared system, and anything published or sent to other people."
    Without it: nothing fails most days, and one day it does. In the file each of the four becomes its own numbered limit. Limits are not cut by the line test. Support: practice.
