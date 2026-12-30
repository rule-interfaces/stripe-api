public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceTier: Hashable, Sendable, JSON.Coded {
        public var flatAmount: Int64?
        public var flatAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var upTo: Int64?

        public init(
            flatAmount: Int64? = nil,
            flatAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            upTo: Int64? = nil
        ) {
            self.flatAmount = flatAmount
            self.flatAmountDecimal = flatAmountDecimal
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
            self.upTo = upTo
        }
    }
}
