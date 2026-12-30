public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsAmountDetailsResourceLineItemsListResourceLineItemResourceTax: Hashable, Sendable, JSON.Coded {
        public var totalTaxAmount: Int64

        public init(totalTaxAmount: Int64) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomUnitAmount: Hashable, Sendable, JSON.Coded {
        public var maximum: Int64?
        public var minimum: Int64?
        public var preset: Int64?

        public init(maximum: Int64? = nil, minimum: Int64? = nil, preset: Int64? = nil) {
            self.maximum = maximum
            self.minimum = minimum
            self.preset = preset
        }
    }
}
