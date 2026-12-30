public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasurySharedResourceInitiatingPaymentMethodDetailsUsBankAccount: Hashable, Sendable, JSON.Coded {
        public var bankName: String?
        public var last4: String?
        public var routingNumber: String?

        public init(bankName: String? = nil, last4: String? = nil, routingNumber: String? = nil) {
            self.bankName = bankName
            self.last4 = last4
            self.routingNumber = routingNumber
        }
    }
}
