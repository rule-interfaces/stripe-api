public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentProcessingCustomerNotification: Hashable, Sendable, JSON.Coded {
        public var approvalRequested: Bool?
        public var completesAt: Int64?

        public init(approvalRequested: Bool? = nil, completesAt: Int64? = nil) {
            self.approvalRequested = approvalRequested
            self.completesAt = completesAt
        }
    }
}
