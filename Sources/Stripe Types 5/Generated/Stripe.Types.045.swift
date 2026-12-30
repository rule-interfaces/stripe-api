public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundNextAction: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var displayDetails: Stripe.RefundNextActionDisplayDetails?

        public init(type: String, displayDetails: Stripe.RefundNextActionDisplayDetails? = nil) {
            self.type = type
            self.displayDetails = displayDetails
        }
    }
}
