public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionCurrencyConversion: Hashable, Sendable, JSON.Coded {
        public var amountSubtotal: Int64
        public var amountTotal: Int64
        public var fxRate: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var sourceCurrency: String

        public init(amountSubtotal: Int64, amountTotal: Int64, fxRate: Coder::Coder.Text<Decimal::Decimal.Format128>, sourceCurrency: String) {
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
            self.fxRate = fxRate
            self.sourceCurrency = sourceCurrency
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionManagedPayments: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
