public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardLifecycleConditions: Hashable, Sendable, JSON.Coded {
        public var paymentCount: Int64

        public init(paymentCount: Int64) {
            self.paymentCount = paymentCount
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardShippingCustoms: Hashable, Sendable, JSON.Coded {
        public var eoriNumber: String?

        public init(eoriNumber: String? = nil) {
            self.eoriNumber = eoriNumber
        }
    }
}
