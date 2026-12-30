public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutPaymentMethodOptionsMandateOptionsBacsDebit: Hashable, Sendable, JSON.Coded {
        public var referencePrefix: String?

        public init(referencePrefix: String? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}
