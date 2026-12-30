public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptionsMandateOptionsSepaDebit: Hashable, Sendable, JSON.Coded {
        public var referencePrefix: String?

        public init(referencePrefix: String? = nil) {
            self.referencePrefix = referencePrefix
        }
    }
}
