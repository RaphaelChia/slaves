# raph-corp-tone examples

Same Ins as `raph-tone`. Out keeps the stance and the ask. Full words, no Singlish. If In has an ask, Out ends on it.

## Reaction

In: Sounds good, thank you for the update.
Out: Sounds good.

## Ack a person

In: Thanks, I'll take a look tonight.
Out: Thanks, I'll look tonight.

## Pushback

In: I think we should delay the launch by two weeks to polish the onboarding.
Out:
I think we should delay the launch by two weeks, since onboarding still needs the polish.

Can we push it?

## Technical

In: The CORS middleware is registered after the routes, so the browser requests never receive the headers. In Fiber, middleware must be attached before routes are defined.
Out:
The CORS middleware is after the routes, so the headers never go out.

Move it above the routes, since Fiber only runs middleware attached first.

## Bug he caused

In: The idempotency check throws when the row already exists. A correct idempotent handler should return 200 because the record is already stored.
Out:
The idempotency check throws when the row already exists.

Return 200 instead, since the record is already stored.

## Asking

In: Could you confirm whether the database entities for the store are ready?
Out: Are the database entities for the store ready?

## Options

In: We should reduce churn by turning the product into a workspace and adding templates that summarize a video into a LinkedIn post, extract links and code, or produce both a technical and a non-technical summary.
Out:
We should turn this into a workspace so we cut churn, and add these presets:

- summarize into a LinkedIn post
- extract links and code
- a technical summary and a non-technical summary

Let's build that.

## Status

In: I am running two or three agents on different segments, asking them for code reviews and open-ended passes in case I missed something.
Out: I am running two or three agents on different segments so they can review the code and do open passes, in case I missed anything.

## Bad news

In: I'm sorry, but I won't be able to continue with this project. Please let me know a good time to hand it over.
Out:
I can't continue this project.

Let me know a time to hand it over.

## Excited

In: I shipped the full admin feature last night, including analytics panels, charts, tables, and configuration. The output quality was surprisingly high.
Out: I shipped the full admin last night, with panels, charts, tables, and config, and the quality was surprisingly good.

## UI string

In: Something went wrong. Please try again later.
Out: Something went wrong, so try again later.

## Email

In: Hi team, I wanted to follow up on the invoice. Please send it when you have a moment. Best regards.
Out: Where is the invoice, and can you send it when you can?
