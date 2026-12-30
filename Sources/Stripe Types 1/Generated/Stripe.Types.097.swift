public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountRequirementsAlternative: Hashable, Sendable, JSON.Coded {
        public var alternativeFieldsDue: [String]
        public var originalFieldsDue: [String]

        public init(alternativeFieldsDue: [String], originalFieldsDue: [String]) {
            self.alternativeFieldsDue = alternativeFieldsDue
            self.originalFieldsDue = originalFieldsDue
        }
    }
}
