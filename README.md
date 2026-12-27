# eu-celex

Use this package when you take a CELEX number, the identifier EUR-Lex gives each document, as text, such as 32004R0261, and need its sector, year, document type and number, or a corrigendum's or consolidated version's suffix.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/eu-celex", branch: "main")`
- `.product(name: "EU CELEX", package: "eu-celex")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `EU CELEX` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### EU_CELEX

- `EU.CELEX` (struct)
- `EU.CELEX.Descriptor` (enum)
- `EU.CELEX.Error` (enum)
- `EU.CELEX.Sector` (enum)
- `EU.CELEX.Suffix` (enum)
