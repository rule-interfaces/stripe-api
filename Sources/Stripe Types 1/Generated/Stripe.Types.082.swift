public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateSingleUse: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>) {
            self.amount = amount
            self.currency = currency
        }
    }
}
