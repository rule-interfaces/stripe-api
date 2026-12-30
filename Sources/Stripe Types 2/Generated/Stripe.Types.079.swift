public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTransactionAchCreditTransferData: Hashable, Sendable, JSON.Coded {
        public var customerData: String?
        public var fingerprint: String?
        public var last4: String?
        public var routingNumber: String?

        public init(customerData: String? = nil, fingerprint: String? = nil, last4: String? = nil, routingNumber: String? = nil) {
            self.customerData = customerData
            self.fingerprint = fingerprint
            self.last4 = last4
            self.routingNumber = routingNumber
        }
    }
}
