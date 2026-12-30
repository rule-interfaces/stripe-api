public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeP24: Hashable, Sendable, JSON.Coded {
        public var reference: String?

        public init(reference: String? = nil) {
            self.reference = reference
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceReceiverFlow: Hashable, Sendable, JSON.Coded {
        public var amountCharged: Int64
        public var amountReceived: Int64
        public var amountReturned: Int64
        public var refundAttributesMethod: String
        public var refundAttributesStatus: String
        public var address: String?

        public init(amountCharged: Int64, amountReceived: Int64, amountReturned: Int64, refundAttributesMethod: String, refundAttributesStatus: String, address: String? = nil) {
            self.amountCharged = amountCharged
            self.amountReceived = amountReceived
            self.amountReturned = amountReturned
            self.refundAttributesMethod = refundAttributesMethod
            self.refundAttributesStatus = refundAttributesStatus
            self.address = address
        }
    }
}
