# 0001: Core does not depend on Unity

**Status:** accepted, December 2026

## Context

The AI is the point of this project. Code tangled up with Unity objects can only be tested by pressing Play, and can only ever run in Unity.

## Decision

All reasoning lives in `NonServiam.Core`, compiled with `noEngineReferences`. Unity-facing code lives in `NonServiam.Game` and passes plain data in and out.

## Consequences

- Core tests run in seconds, in CI, without a Unity licence.
- The same citizen could later run somewhere else, such as a robotics simulator.
- `Vector2` and `Mathf` are not available in Core. We use small types of our own and convert at the edge.
- Core can use C# 9 at most, because that is what Unity compiles.
