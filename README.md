# effect-exit

The exit effect: ends the process through an effect handler.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/effect-exit", branch: "main")`
- `.product(name: "Effect Exit", package: "effect-exit")`
- `.product(name: "Effect Exit Dependency", package: "effect-exit")`, which needs `traits: ["Dependency"]` on the `.package` line

## Products

- `Effect Exit` (library)
- `Effect Exit Dependency` (library)

## Traits

- `Dependency`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Effect_Exit

- `Effect.Exit` (struct)
- `Effect.Exit.Failure` (typealias)
- `Effect.Exit.Handler` (struct)
- `Effect.Exit.Value` (typealias)

### Effect_Exit_Dependency

- `Effect.Exit.Handler.Key` (enum)
- `Effect.Exit.HandlerKey` (typealias)
