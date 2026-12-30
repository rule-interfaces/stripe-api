public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentPaymentMethodOptionsKlarna: Hashable, Sendable, JSON.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var preferredLocale: String?

        public init(currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil, preferredLocale: String? = nil) {
            self.currency = currency
            self.preferredLocale = preferredLocale
        }
    }
}
