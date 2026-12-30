public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingRateFixedAmount: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var currencyOptions: [String: Stripe.ShippingRateCurrencyOption]?

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, currencyOptions: [String: Stripe.ShippingRateCurrencyOption]? = nil) {
            self.amount = amount
            self.currency = currency
            self.currencyOptions = currencyOptions
        }
    }
}
