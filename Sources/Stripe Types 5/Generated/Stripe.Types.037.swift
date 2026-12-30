public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceAmountNet: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var netAvailable: [Stripe.BalanceNetAvailable]?
        public var sourceTypes: Stripe.BalanceAmountBySourceType?

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, netAvailable: [Stripe.BalanceNetAvailable]? = nil, sourceTypes: Stripe.BalanceAmountBySourceType? = nil) {
            self.amount = amount
            self.currency = currency
            self.netAvailable = netAvailable
            self.sourceTypes = sourceTypes
        }
    }
}
