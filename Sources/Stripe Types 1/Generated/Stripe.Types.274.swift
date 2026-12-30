public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationFleetNonFuelPriceData: Hashable, Sendable, JSON.Coded {
        public var grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(grossAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.grossAmountDecimal = grossAmountDecimal
        }
    }
}
