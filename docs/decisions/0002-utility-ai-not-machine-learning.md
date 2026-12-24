# 0002: Utility AI, not machine learning

**Status:** accepted, December 2026

## Context

The citizen has to choose between helping, refusing, fleeing and obeying, for reasons a player can sense and we can explain.

## Decision

Score each action with weighted considerations and pick the best. No neural network and no language model makes a decision.

## Consequences

- Every choice can be traced to numbers, which is also what the write-up needs.
- We tune weights by hand. That takes patience, but every change has a visible cause.
- Behaviour is only as rich as the considerations we think of.
- We can revisit this once the plain version works and we can say what it lacks.
