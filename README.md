# resequencer

Use this package when values are produced out of order but must be consumed in order: frames rendered in parallel and handed to an encoder one by one, replies to numbered requests, chunks of a download.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/resequencer", branch: "main")`
- `.product(name: "Resequencer", package: "resequencer")`

## Products

- `Resequencer` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Resequencer

- `Resequencer` (struct)
- `Resequencer.Error` (enum)
