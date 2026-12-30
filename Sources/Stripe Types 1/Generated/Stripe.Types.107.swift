public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputePaymentMethodDetailsPaypal: Hashable, Sendable, JSON.Coded {
        public var caseId: String?
        public var reasonCode: String?

        public init(caseId: String? = nil, reasonCode: String? = nil) {
            self.caseId = caseId
            self.reasonCode = reasonCode
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutAffirmPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
