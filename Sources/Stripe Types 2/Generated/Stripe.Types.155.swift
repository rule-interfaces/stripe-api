public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundDestinationDetailsMultibanco: Hashable, Sendable, JSON.Coded {
        public var reference: String?
        public var referenceStatus: String?

        public init(reference: String? = nil, referenceStatus: String? = nil) {
            self.reference = reference
            self.referenceStatus = referenceStatus
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundDestinationDetailsMxBankTransfer: Hashable, Sendable, JSON.Coded {
        public var reference: String?
        public var referenceStatus: String?

        public init(reference: String? = nil, referenceStatus: String? = nil) {
            self.reference = reference
            self.referenceStatus = referenceStatus
        }
    }
}
