public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceAccountStatusDetails: Hashable, Sendable, JSON.Coded {
        public var active: Stripe.BankConnectionsResourceAccountStatusDetailsApiResourceActiveStatusDetails?

        public init(active: Stripe.BankConnectionsResourceAccountStatusDetailsApiResourceActiveStatusDetails? = nil) {
            self.active = active
        }
    }
}
