public import EU
public import ISO_3166_1
public import ISO_8601_1

extension EU.CELEX {

    @frozen public enum Suffix: Hashable {

        case corrigendum(Int)

        case consolidated(ISO.`8601`.`1`.CalendarDate)

        case transposition(country: ISO.`3166`.`1`.Alpha3, number: String)
    }
}

extension EU.CELEX.Suffix {

    public var text: String {
        switch self {
        case .corrigendum(let sequence):
            "R(" + EU.CELEX.digits(sequence, count: 2) + ")"

        case .consolidated(let date):
            "-" + date.basic

        case .transposition(let country, let number):
            country.value.uppercased() + "_" + number
        }
    }
}
