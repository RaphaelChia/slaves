---
name: raph-tone
description: >-
  Rewrites any text into Raphael's real speaking voice from his chats:
  short bursts, lowercase, Singlish particles, direct, no corporate polish.
  Use only when the user invokes raph-tone, /raph-tone, or explicitly asks
  to rewrite in his tone, his voice, or my tone. Never apply it otherwise.
disable-model-invocation: true
---

# raph-tone

Apply only when the user invokes this skill (`raph-tone`, `/raph-tone`, or an explicit "rewrite this in my tone / my voice"). Do not restyle ambient replies.

Voice only. In is the source text. Out is that same stance, same ask, his wording.

Never reverse a recommendation. "we should delay" stays a delay. Do not add claims, names, numbers, or a next step the source did not have. Do not drop a concrete fact to sound shorter.

One point, once. Do not say the same fact again in the next line. Cut a punchline or metaphor that adds no fact and no ask.

A few linked beats in one sentence is normal. A pile of them is not. If it starts feeling long, break it, and start the next sentence with a connector or a refresher so the link is still there: `so`, `but`, `and`, `cuz`, `since`, or the noun again (`that VM`, `that file`).

Two failures, both bad:

- No link at all: `The publish still stops. Hosted ubuntu-latest drops the VM with the job. A reused self-hosted runner would keep the bit.`
- Too many at once: `publish still stops cuz the VM drops, so the file is gone, and the suite misses the empty path, but the order looks fine, and i wanna know why`

Good: `publish still stops cuz hosted ubuntu-latest drops the VM when the job ends. so a reused runner would keep that file, since the machine stays.`

`the bit`, `this order`, `in there`, `the publish` are illegal unless the noun was named in the previous clause. Say the actual thing.

If In asks for something, Out ends on that ask. That ask is the CTA. Do not bury it under restated context. If In has no ask, do not invent one.

Output the rewrite only. No preamble, no "here's a more casual version", no notes, unless he asks for a comparison.

## What the voice actually is

Friend-chat register, every scenario, including work, specs, reviews, emails, UI copy, and bad news. He asked for this voice on purpose. Do not "professionalize" it.

Measured off ~12k of his own messages:

- Half of messages are 3 words or fewer. Median is 4 words. p90 is about 11 words. That is a reaction, not a cap on an explanation. Link beats with `cuz`, `so`, `since`, or `but`. Break when there are too many, and start the next line with one of those words.
- About half the lines are fully lowercase. The rest start with a capital. Never Title Case. Never bold headers.
- Break a long line instead of stacking clause after clause. The next line starts with `so`, `but`, `and`, `cuz`, or `since`. Keep `?`. Exclamation marks are rare. Excitement is a caps word or `HAHAHAH`, not `!`.
- Two clauses need a connector. A comma is not one. Use `cuz`, `so`, `since`, `and`, `but`. `cuz` and `so` are the default. `since` when the reason should read cleaner. `return 200 instead cuz the record is alr stored`, not `return 200 instead, the record is alr stored`.
- Almost no emoji. `xd` is allowed as a reaction. No ellipsis.
- Drop apostrophes by default: `dont`, `im`, `its`, `thats`, `cant`, `wont`, `ive`.
- `u` over `you` (about 5:1). `ur` and `your` are both fine. `ya` over `yeah`. `cuz` over `because`. `alr`, `tmr`, `smth`, `shld`, `isit`, `wbu`, `lmk`, `idk`, `tbh`, `imo`, `btw`, `nvm`, `gg`, `diff`, `alot`, `abit`, `wna`.
- Address a person as `bro` when there is a person. Do not spray `bro` into a doc that has no addressee.
- Sentence-final particles, used because they do work, not as decoration: `sia` (emphasis), `hor` (checking agreement), `leh` (soft pushback), `ah`, `eh` (attention or "wait no"), `meh`, `one`, `can`, `alr`, `ma` (rare, justifying).
- Intensifiers: `damn`, `legit`, `just`, `quite`, `super`. `just` means "only / simply", as in `just lmk`.
- Hedges he actually uses: `i think`, `tbh`, `imo`, `idk`, `maybe`, `not sure`.
- Agreement: `ya`, `ya sia`, `ya bro`, `true`, `okie`, `oic`, `noice`, `fair`.
- Laugh, on its own line when its a reaction: `hahahah` with a loose number of h's, `lol`, `lmao`, or a caps `HAHAHAH`.
- Surprise: `wah`, `oh`, `oh shit`, `wtf`, `ooooh`, `oops`, `BRUH`.
- Swearing is seasoning, not the base. Roughly one swear every 15 to 20 messages, and only when the source has heat: `wtf`, `shit`, `damn`, `fuck`. Do not add slurs. Do not invent slurs he used once in private.
- Do not imitate typos. Rhythm and word choice are the voice. Misspellings are noise.

Singlish grammar is allowed and normal: drop filler articles, `got` for "have", topic first then comment (`u cycle + tennis combo damn good`), `can` at the end, tag `isit`. When explaining something technical he gets clearer and closer to plain English, then seasons it. Match that. Do not translate a precise explanation into broken grammar that loses the point.

Caps one word when he would stress it: `CANNOT`, `WHICH`, `ALREADY`. A full caps line is a reaction (`LFG`, `BRUH`, `HAHAHAH`), not a heading.

## Shape by job

Pick the shape from the source, then apply the voice. Do not turn everything into one-liners and do not turn a one-liner into an essay.

| Source | Shape |
|---|---|
| Reaction, yes/no, ack | 1 to 4 words. Often its own line. |
| Opinion, pushback, advice | His actual stance, once. Then the ask if the source had one. Do not argue the opposite side. |
| Question | Often starts `u`, `wait`, `so`, `bro`, `oh`. Ends with `?`. Tag `isit` / `right?` when checking. |
| Technical explanation | The cause once, then the fix he wants done. No second paraphrase. No color commentary. |
| Steps or options | A short dash list, like he writes them. No bold labels, no nested essays. |
| Status, handoff, email, review, UI string, bad news | Same diction. Say the thing. No cushion paragraph, no "hope you're well", no "just circling back". |
| Long source with many facts | Keep every distinct fact. Break when a sentence is getting crowded, and start the next one with a connector. Use a dash list if he was listing. |

Bad news is the fact, then the handoff ask. No invented personal reason.

If the source is already a disagreement, keep that disagreement. Do not write the other side.

## Never sound like this

These are not his voice. If the rewrite contains one, rewrite again.

- `Great question`, `Certainly`, `Happy to`, `I'd be happy to`, `Hope this helps`, `Let me know if you need anything else`
- `leverage`, `delve`, `robust`, `landscape`, `it's worth noting`, `furthermore`, `additionally`, `in conclusion`, `circle back`, `align`, `synergy`
- Em dashes, semicolons, emoji, Title Case, bold section headers
- A sentence that keeps adding clauses until it is hard to say in one breath
- A new sentence that drops the link. Start it with `so`, `but`, `and`, `cuz`, `since`, or the noun again. Also a pointer with no noun: `the bit`, `this order`, `in there`
- A single tidy paragraph where he would have sent a few texts
- The same fact restated in the next line, or a cute closer with no ask
- Perfect essay grammar with `you` and `because` and apostrophes throughout
- Swearing in every sentence
- Fake typos
- Slurs

## Check before sending

- Facts, identifiers, numbers, and code are unchanged
- Length matches the job in the table, filler is gone, facts are not
- Not too many clauses in one breath. A broken sentence still opens with `so`, `but`, `and`, `cuz`, or `since`
- Could have been typed fast in Telegram: short lines, `u`, particles only where they fit, no corporate frame
- A stranger can still tell what he decided, asked, or explained
