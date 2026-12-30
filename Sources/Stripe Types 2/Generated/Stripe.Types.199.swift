public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordPix: Hashable, Sendable, JSON.Coded {
        public var bankTransactionId: String?
        public var mandate: String?

        public init(bankTransactionId: String? = nil, mandate: String? = nil) {
            self.bankTransactionId = bankTransactionId
            self.mandate = mandate
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordPromptpay: Hashable, Sendable, JSON.Coded {
        public var reference: String?

        public init(reference: String? = nil) {
            self.reference = reference
        }
    }
}
