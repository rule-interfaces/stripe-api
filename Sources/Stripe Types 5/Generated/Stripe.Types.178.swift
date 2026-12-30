public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPaymentIntentAsyncWorkflowsResourceInputs: Hashable, Sendable, JSON.Coded {
        public var tax: Stripe.PaymentFlowsPaymentIntentAsyncWorkflowsResourceInputsResourceTax?

        public init(tax: Stripe.PaymentFlowsPaymentIntentAsyncWorkflowsResourceInputsResourceTax? = nil) {
            self.tax = tax
        }
    }
}
