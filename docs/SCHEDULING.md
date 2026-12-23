# Scheduling and unattended work

Read this before scheduling, starting or resuming unattended work, and link it in every scheduled prompt.

- Record the task ID, scope, budget, start time, and any recurrence or stopping condition in the task. Use the developer's local time by default and ask whether they prefer another time zone. If their local zone is unclear, ask which one to use. Confirm the scheduled date, time, and named zone. For recurring work, keep the requested local time across daylight saving changes where the scheduler supports it.
- Account for the [available budget](../AGENTS.md#work-within-the-available-budget) when planning the run.
- Before scheduling a run, and before delegating any part of it, check that each chosen provider and model has budget left, including weekly and other longer limits. Use the runner's usage figures and recent limit errors in handoffs. A provider listed as available may still have none. If the remaining budget cannot be checked, say so and ask the developer. When no developer is there to answer, use a provider known to have budget.
- Do not leave the run depending on delegated work that has not started. Confirm it is running, or schedule a check with a time limit. If it has not started by then, cancel it, record why and continue with other work.
- Before a long run, inspect the relevant OS settings on the machine that will execute it. Check sleep and hibernation, laptop lid behavior and power source where applicable, pending or scheduled restarts, and whether the work can continue if the session locks or signs out. Consider the expected run window. If a setting cannot be checked or an interruption could still occur, record the uncertainty and checkpoint the work so it can resume.
- Explain any proposed OS setting change, its effect, and how it can be restored. Get the developer's approval before making it. Record the original and temporary values and verify the new settings before the run. After the run ends, report any changed settings and request any outstanding restoration decision under the [return-time rules](#defer-decisions-until-the-developer-returns). Restore and verify them once the developer approves, including when the run ended early.
- Save a [handoff](../AGENTS.md#handoff) before starting and update it at meaningful checkpoints. When the run ends, including when it is blocked or interrupted, write a status report in the owning task and link it in the completion message. Include the actual run times and time zone, what was completed, deliverable links and repository status, verification results, unfinished work or decisions, and the next step. Include any OS setting changes and their restoration status.

## Defer decisions until the developer returns

- Record the developer's specified return date, time and named time zone in the task, handoff and every scheduled prompt, including continuations. Keep this time separate from the deadline, wrap-up, report time and hard stop, even if they coincide. If the return time is unknown, record that and hold decision requests until the developer is available.
- Make routine, reversible decisions within the agreed scope as you go. A decision is critical when an agreed outcome or consequential action still requires the developer's judgment or explicit approval after checking the project docs, existing authorization and available alternatives. Examples include unresolved design intent that affects the agreed outcome and an irreversible action that requires approval. Use an authorized alternative when it meets the goal. Skip optional steps that would require new approval.
- Queue only critical decisions in the handoff. Record the decision, why it needs the developer, the available options and what depends on it. Pause the affected work and continue all independent authorized work and verification. Apply this timing to clarification and approval requests throughout `AGENTS.md` and the project docs, including software access and OS changes or restoration. Follow any immediate incident reporting requirements.
- Raise queued decisions at or after the specified return time. An earlier status report may list them for information. If the run ends first, leave the requests in the handoff for the next authorized follow-up. Explicit approval is still required where applicable, and the run's stopping conditions still apply.

## Choose the run type

Record the run type in the task and in every scheduled prompt. Follow the developer's stated intent. Treat “finish this build by 09:00” as **deadline-based** and “work on this overnight until 09:00” as **time-budgeted**. Clarify genuinely ambiguous requests before scheduling.

- **Deadline-based** — Finish when the deliverable and its acceptance checks are complete. Report the result by the deadline.
- **Time-budgeted** — Use the agreed working window for productive work within scope. Record the start, wrap-up time, report time and hard stop, with dates and named time zone. Reserve enough time for verification, delivery and reporting. Track the run separately from individual tasks, which can close as their criteria are met.

## Checkpoints and continuation checks

For time-budgeted runs, schedule a start, wrap-up and final report unless the developer specifies a different plan. Add independent continuation checks only when the developer asks for them, because each one uses budget. Without them a run that stops early may not resume, so say so when agreeing the schedule. When checks are requested, use hourly ones for overnight work unless another interval suits the window and budget. For a run ending at 09:00, for example, check hourly through 07:00, wrap up at 08:00 and report by 08:45. Use one-time triggers for a single night. Verify the scheduled times and record the triggers in the task. If the scheduler cannot support requested checks, disclose the recovery gap and use the available checkpoint mechanism.

Each scheduled prompt, including start, continuation, wrap-up and report, must work on its own after the previous turn ends. Include the task ID, scope, repository, handoff location, time zone, boundaries and budget. Require the following checks even if the previous turn reported completion.

1. Check the actual time and any cancellation first. Never start or resume work at or after the hard stop. From wrap-up onward, limit work to verification, safe shutdown, delivery and reporting. Respect valid early stops and recheck temporary blockers before resuming.
2. Read the latest handoff, inspect the worktree and check for active workers. Coordinate with an active run to avoid duplicate work. If idle, independently compare the developer's goals with the actual result and remaining opportunities. A completed subtask or previous success message alone cannot cancel the window.
3. Resume the highest-value authorized work. Keep the next checkpoint available if a turn ends or a temporary limit interrupts work. At wrap-up, stop starting features and bring delegated work to a close. Finish the report and stop all run activity before the hard stop.

## Repeat the development cycle

During a time-budgeted run, repeat this cycle until wrap-up. Choose a useful improvement, implement it, verify it through the normal workflow, then critically review the result. Check what passing tests missed, including incomplete interactions, failure paths, usability and recovery. Reprioritize the remaining opportunities, save evidence and the next action in the [handoff](../AGENTS.md#handoff), and begin the next cycle. Completing the original list, producing a build or passing all tests triggers this review.

## Early stops and accountability

Before wrap-up, stop only on developer cancellation, an exhausted or insufficient [available budget](../AGENTS.md#work-within-the-available-budget), a genuine blocker that prevents all productive authorized work, or an independent review finding no meaningful work left in scope. For the last case, request a separate reviewer to check the goals, evidence and remaining opportunities. If unavailable, use the next continuation check, if one is scheduled, or continue authorized work until wrap-up. If none can be identified, save the handoff and report the early stop as unreviewed. Record the finding and alternatives considered. Avoid busywork, unauthorized scope expansion and spending usage merely to fill time.

Keep a brief cycle log with start and finish times, outcomes and interruptions. In the end-of-run report include planned and actual working periods, completed cycle count, usage or capacity limits, changes, verification results, untested areas and remaining opportunities. Account for any unused working time, including early stops and gaps between turns. Distinguish reserved wrap-up time from idle time. Label estimates and unknowns. If interrupted, save the reason and remaining window in the handoff and complete the report at the next authorized opportunity.
