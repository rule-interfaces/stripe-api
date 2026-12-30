public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsKonbini: Hashable, Sendable, JSON.Coded {
        public var confirmationNumber: String?
        public var expiresAfterDays: Int64?
        public var expiresAt: Int64?
        public var productDescription: String?
        public var setupFutureUsage: String?

        public init(confirmationNumber: String? = nil, expiresAfterDays: Int64? = nil, expiresAt: Int64? = nil, productDescription: String? = nil, setupFutureUsage: String? = nil) {
            self.confirmationNumber = confirmationNumber
            self.expiresAfterDays = expiresAfterDays
            self.expiresAt = expiresAt
            self.productDescription = productDescription
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
