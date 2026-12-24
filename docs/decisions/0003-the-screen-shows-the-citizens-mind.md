# 0003: The screen shows the citizen's mind

**Status:** accepted for the challenge weeks, December 2026. Reviewed after the first screenshot test.

## Context

Games have used colour and distortion to show what their player character feels. *Gris* and *Hellblade* are well-known examples. We want the citizen's inner state to be visible without a meter, and we want the AI to be something the game cannot do without.

## Decision

The player controls Lucifer, but the screen shows the world as the citizen perceives it. Lucifer's look and the colour of the room are driven by the citizen's trust and fear.

## Consequences

- Showing the AI's state becomes part of the game instead of a debug tool.
- The first version is small: three looks for Lucifer and one colour shift.
- Players may not work out whose eyes they are looking through. That is the biggest risk, so we test it first.
- Later, false beliefs can appear on screen as things that never happened.
- The citizen is a model of some ideas from psychology. We do not claim it is conscious or feels anything.

## How we will know

Show someone two screenshots, one feared and one trusted, and ask: "How does this person feel about you?" If most people cannot tell, we change the look before building more.
