public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPaymentIntentAsyncWorkflowsResourceInputsResourceTax: Hashable, Sendable, JSON.Coded {
        public var calculation: String

        public init(calculation: String) {
            self.calculation = calculation
        }
    }
}
