public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionKonbini: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Int64
        public var stores: Stripe.PaymentIntentNextActionKonbiniStores
        public var hostedVoucherUrl: String?

        public init(expiresAt: Int64, stores: Stripe.PaymentIntentNextActionKonbiniStores, hostedVoucherUrl: String? = nil) {
            self.expiresAt = expiresAt
            self.stores = stores
            self.hostedVoucherUrl = hostedVoucherUrl
        }
    }
}
