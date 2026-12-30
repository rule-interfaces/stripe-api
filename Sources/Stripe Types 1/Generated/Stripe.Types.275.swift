public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationFleetTaxData: Hashable, Sendable, JSON.Coded {
        public var localAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var nationalAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(localAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, nationalAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.localAmountDecimal = localAmountDecimal
            self.nationalAmountDecimal = nationalAmountDecimal
        }
    }
}
