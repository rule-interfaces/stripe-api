public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionFuelData: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var unit: String
        public var unitCostDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var industryProductCode: String?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            type: String,
            unit: String,
            unitCostDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>,
            industryProductCode: String? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.type = type
            self.unit = unit
            self.unitCostDecimal = unitCostDecimal
            self.industryProductCode = industryProductCode
            self.quantityDecimal = quantityDecimal
        }
    }
}
