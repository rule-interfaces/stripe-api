public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationTokensResourceMandateData: Hashable, Sendable, JSON.Coded {
        public var customerAcceptance: Stripe.ConfirmationTokensResourceMandateDataResourceCustomerAcceptance

        public init(customerAcceptance: Stripe.ConfirmationTokensResourceMandateDataResourceCustomerAcceptance) {
            self.customerAcceptance = customerAcceptance
        }
    }
}
