public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalInvoiceList: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalPaymentMethodUpdate: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var paymentMethodConfiguration: String?

        public init(enabled: Bool, paymentMethodConfiguration: String? = nil) {
            self.enabled = enabled
            self.paymentMethodConfiguration = paymentMethodConfiguration
        }
    }
}
