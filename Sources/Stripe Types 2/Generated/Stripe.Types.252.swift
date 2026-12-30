public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceIndividualName: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var optional: Bool

        public init(enabled: Bool, optional: Bool) {
            self.enabled = enabled
            self.optional = optional
        }
    }
}
