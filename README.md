# effect-exit

Use this package when code should end the process by performing an effect, so that a test can swap the ending for a handler that does not exit. Call `Effect.Exit.perform(code:)`; the handler is read from `Effect.Context` under `Effect.Exit.Handler.Key`. The effect vocabulary and `Effect.Context` are in effect.

## Laws

- `Effect.Exit.Handler.live` ends the process normally with the effect's `code`. The test value of `Effect.Exit.Handler.Key` suspends for ever and never returns, even when cancelled.
