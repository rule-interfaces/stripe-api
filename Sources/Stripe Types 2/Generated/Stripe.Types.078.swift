public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceMandateNotificationSepaDebitData: Hashable, Sendable, JSON.Coded {
        public var creditorIdentifier: String?
        public var last4: String?
        public var mandateReference: String?

        public init(creditorIdentifier: String? = nil, last4: String? = nil, mandateReference: String? = nil) {
            self.creditorIdentifier = creditorIdentifier
            self.last4 = last4
            self.mandateReference = mandateReference
        }
    }
}
