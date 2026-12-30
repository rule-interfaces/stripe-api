public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryReceivedCreditsResourceStatusTransitions: Hashable, Sendable, JSON.Coded {
        public var postedAt: Int64?

        public init(postedAt: Int64? = nil) {
            self.postedAt = postedAt
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryReceivedDebitsResourceDebitReversalLinkedFlows: Hashable, Sendable, JSON.Coded {
        public var issuingDispute: String?

        public init(issuingDispute: String? = nil) {
            self.issuingDispute = issuingDispute
        }
    }
}
