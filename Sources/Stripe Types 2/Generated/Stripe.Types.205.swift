public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordTwint: Hashable, Sendable, JSON.Coded {
        public var mandate: String?

        public init(mandate: String? = nil) {
            self.mandate = mandate
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordUpi: Hashable, Sendable, JSON.Coded {
        public var vpa: String?

        public init(vpa: String? = nil) {
            self.vpa = vpa
        }
    }
}
