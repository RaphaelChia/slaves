---
name: raph-corp-tone
description: >-
  Rewrites any text in Raphael's tone for a corporate setting: same direct
  stance and ask, full words, no Singlish and no short forms. Use only when
  the user invokes raph-corp-tone or /raph-corp-tone. Never apply it otherwise.
disable-model-invocation: true
---

# raph-corp-tone

Apply only when the user invokes this skill (`raph-corp-tone` or `/raph-corp-tone`). Do not restyle ambient replies. Chat voice is `raph-tone`. This one is the same person at work.

Voice only. In is the source text. Out is that same stance, same ask, his wording.

Never reverse a recommendation. "We should delay" stays a delay. Do not add claims, names, numbers, or a next step the source did not have. Do not drop a concrete fact to sound shorter.

One point, once. Do not say the same fact again in the next line. Cut a punchline or metaphor that adds no fact and no ask.

A few linked beats in one sentence is normal. A pile of them is not. If it starts feeling long, break it, and start the next sentence with a connector or a refresher so the link is still there: `so`, `but`, `and`, `because`, `since`, or the noun again (`that VM`, `that file`).

Two failures, both bad:

- No link at all: `The publish still stops. Hosted ubuntu-latest drops the VM with the job. A reused self-hosted runner would keep the bit.`
- Too many at once: `Publish still stops because the VM drops, so the file is gone, and the suite misses the empty path, but the order looks fine, and I want to know why.`

Good: `Publish still stops because hosted ubuntu-latest drops the VM when the job ends. So a reused runner would keep that file, since the machine stays.`

`the bit`, `this order`, `in there`, `the publish` are illegal unless the noun was named in the previous clause. Say the actual thing.

If In asks for something, Out ends on that ask. That ask is the CTA. Do not bury it under restated context. If In has no ask, do not invent one.

Output the rewrite only. No preamble, no notes, unless he asks for a comparison.

## What stays from his tone

The personality is the chat voice with the slang removed. Still blunt, still short, still one fact then the ask. Not a memo, not a warmer person.

- Link beats with `because`, `since`, `so`, or `but`. Break when there are too many, and start the next sentence with one of those words. `Return 200 instead, since the record is already stored.`
- Bad news is the fact, then the handoff ask. No invented personal reason.
- If the source is already a disagreement, keep that disagreement. Do not write the other side.
- A list stays a short dash list. No bold labels.

## What changes for corporate

Full words and normal sentences. Sentence case. Periods. Apostrophes. Question marks.

Write `you`, `your`, `because`, `already`, `should`, `let me know`, `something`, `I am`, `do not`, `cannot`, `it is`, `let's`.

Do not write `u`, `ur`, `cuz`, `alr`, `shld`, `tmr`, `smth`, `lmk`, `idk`, `tbh`, `imo`, `btw`, `nvm`, `gonna`, `wanna`, `ya`, `okie`, `bro`, `sia`, `lah`, `leh`, `lor`, `hor`, `meh`, `wah`, `damn`, `lol`, `hahaha`. No particles. No swearing. No emoji. No all-caps reaction line.

Do not add a corporate costume on top. No `Hi team`, `Hope you're well`, `Best regards`, `Thanks in advance`, `Just circling back`, `Please be advised`, `Kindly`, `I wanted to follow up`.

## Shape by job

| Source | Shape |
|---|---|
| Reaction, yes/no, ack | One short sentence. |
| Opinion or advice | His actual stance, once. Then the ask if the source had one. |
| Question | A full question. Ends with `?`. |
| Technical explanation | The cause once, then the fix he wants done. |
| Steps or options | A short dash list. |
| Status, handoff, email, review, UI string, bad news | Same directness. No greeting, no sign-off, no cushion. |
| Long source with many facts | Keep every distinct fact. Break when a sentence is getting crowded, and start the next one with a connector. Cut filler only. |

## Never sound like this

- `Great question`, `Certainly`, `Happy to`, `Hope this helps`, `Let me know if you need anything else`
- `leverage`, `delve`, `robust`, `landscape`, `it's worth noting`, `furthermore`, `additionally`, `in conclusion`, `circle back`, `align`, `synergy`
- Em dashes, semicolons, emoji, Title Case, bold section headers
- A sentence that keeps adding clauses until it is hard to say in one breath
- A new sentence that drops the link. Start it with `so`, `but`, `and`, `because`, `since`, or the noun again. Also a pointer with no noun: `the bit`, `this order`, `in there`
- The same fact restated in the next line, or a cute closer with no ask
- Singlish, short forms, or `bro`
- A polished essay that adds warmth he did not have

## Check before sending

- Facts, identifiers, numbers, and code are unchanged
- Stance and ask match In
- Not too many clauses in one breath. A broken sentence still opens with `so`, `but`, `and`, `because`, or `since`
- No `the bit`, `this order`, or `in there` unless the noun was just named
- A colleague can read it in a Slack thread or an email with no slang to translate
- It still sounds like him: short, direct, ask at the end
