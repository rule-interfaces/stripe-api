public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPaymentIntentAsyncWorkflows: Hashable, Sendable, JSON.Coded {
        public var inputs: Stripe.PaymentFlowsPaymentIntentAsyncWorkflowsResourceInputs?

        public init(inputs: Stripe.PaymentFlowsPaymentIntentAsyncWorkflowsResourceInputs? = nil) {
            self.inputs = inputs
        }
    }
}
