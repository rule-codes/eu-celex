public import EU
extension EU {
    public struct CELEX: Sendable, Hashable {

        public let sector: EU.CELEX.Sector

        public let year: Int

        public let type: EU.CELEX.Descriptor?

        public let number: String

        public let suffix: EU.CELEX.Suffix?
    }
}
