public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateSepaDebit: Hashable, Sendable, JSON.Coded {
        public var reference: String
        public var url: String

        public init(reference: String, url: String) {
            self.reference = reference
            self.url = url
        }
    }
}
