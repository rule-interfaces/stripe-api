public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionCardAwaitNotification: Hashable, Sendable, JSON.Coded {
        public var chargeAttemptAt: Int64?
        public var customerApprovalRequired: Bool?

        public init(chargeAttemptAt: Int64? = nil, customerApprovalRequired: Bool? = nil) {
            self.chargeAttemptAt = chargeAttemptAt
            self.customerApprovalRequired = customerApprovalRequired
        }
    }
}
