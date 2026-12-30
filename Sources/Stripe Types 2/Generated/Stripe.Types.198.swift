public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordPaypay: Hashable, Sendable, JSON.Coded {
        public var fingerprint: String?

        public init(fingerprint: String? = nil) {
            self.fingerprint = fingerprint
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordPayto: Hashable, Sendable, JSON.Coded {
        public var bsbNumber: String?
        public var last4: String?
        public var mandate: String?
        public var payId: String?

        public init(bsbNumber: String? = nil, last4: String? = nil, mandate: String? = nil, payId: String? = nil) {
            self.bsbNumber = bsbNumber
            self.last4 = last4
            self.mandate = mandate
            self.payId = payId
        }
    }
}
