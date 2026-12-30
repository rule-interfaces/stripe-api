public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationTokensResourceMandateDataResourceCustomerAcceptance: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var online: Stripe.ConfirmationTokensResourceMandateDataResourceCustomerAcceptanceResourceOnline?

        public init(type: String, online: Stripe.ConfirmationTokensResourceMandateDataResourceCustomerAcceptanceResourceOnline? = nil) {
            self.type = type
            self.online = online
        }
    }
}
