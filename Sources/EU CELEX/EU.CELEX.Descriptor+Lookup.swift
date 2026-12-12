internal import EU
extension EU.CELEX.Descriptor {

    internal static let bySector: [EU.CELEX.Sector: [String: EU.CELEX.Descriptor]] = {
        var table: [EU.CELEX.Sector: [String: EU.CELEX.Descriptor]] = [:]
        for descriptor in allCases {
            table[descriptor.sector, default: [:]][descriptor.code] = descriptor
        }
        return table
    }()

    private static let consolidatedSectors: [EU.CELEX.Sector] = [
        .legislation, .preparatoryDocuments, .internationalAgreements, .complementaryLegislation, .caseLaw, .treaties,
    ]

    internal static func split(
        _ body: Substring,
        in sector: EU.CELEX.Sector
    ) -> (descriptor: EU.CELEX.Descriptor, number: Substring)? {
        switch sector {
        case .consolidatedTexts:
            for candidate in consolidatedSectors {
                if let match = split(body, described: candidate) {
                    return match
                }
            }
            return nil

        case .nationalTranspositionMeasures:
            return split(body, described: .legislation)

        default:
            return split(body, described: sector)
        }
    }

    private static func split(
        _ body: Substring,
        described candidate: EU.CELEX.Sector
    ) -> (descriptor: EU.CELEX.Descriptor, number: Substring)? {
        guard let table = bySector[candidate] else {
            return nil
        }
        for length in stride(from: 3, through: 1, by: -1)
        where body.utf8.count > length || (candidate == .treaties && body.utf8.count == length) {
            let code = body.prefix(length)
            guard code.utf8.allSatisfy(EU.CELEX.isUppercaseLetter), let descriptor = table[String(code)] else {
                continue
            }
            let number = body.dropFirst(length)
            if candidate == .treaties || number.utf8.first.map(EU.CELEX.isDigit) == true {
                return (descriptor, number)
            }
        }
        return nil
    }
}
