public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundDestinationDetailsCrypto: Hashable, Sendable, JSON.Coded {
        public var reference: String?

        public init(reference: String? = nil) {
            self.reference = reference
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundDestinationDetailsEuBankTransfer: Hashable, Sendable, JSON.Coded {
        public var reference: String?
        public var referenceStatus: String?

        public init(reference: String? = nil, referenceStatus: String? = nil) {
            self.reference = reference
            self.referenceStatus = referenceStatus
        }
    }
}
