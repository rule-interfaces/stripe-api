public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationTreasury: Hashable, Sendable, JSON.Coded {
        public var receivedCredits: [String]
        public var receivedDebits: [String]
        public var transaction: String?

        public init(receivedCredits: [String], receivedDebits: [String], transaction: String? = nil) {
            self.receivedCredits = receivedCredits
            self.receivedDebits = receivedDebits
            self.transaction = transaction
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardholderCompany: Hashable, Sendable, JSON.Coded {
        public var taxIdProvided: Bool

        public init(taxIdProvided: Bool) {
            self.taxIdProvided = taxIdProvided
        }
    }
}
