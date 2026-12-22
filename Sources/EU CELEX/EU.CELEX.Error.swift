public import EU
extension EU.CELEX {

    @frozen public enum Error: Swift::Error, Equatable {

        case empty

        case sector(String)

        case year(String)

        case officialJournalC(String)

        case consolidation(String)

        case transposition(String)

        case corrigendum(String, sector: EU.CELEX.Sector)

        case descriptor(String, sector: EU.CELEX.Sector)

        case number(String)
    }
}

extension EU.CELEX.Error: Swift.Hashable {}
