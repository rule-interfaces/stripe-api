public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationCustomerDetails: Hashable, Sendable, JSON.Coded {
        public var customer: String?
        public var customerAccount: String?
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(customer: String? = nil, customerAccount: String? = nil, email: String? = nil, name: String? = nil, phone: String? = nil) {
            self.customer = customer
            self.customerAccount = customerAccount
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}
