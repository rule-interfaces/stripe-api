public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsAchCreditTransfer: Hashable, Sendable, JSON.Coded {
        public var accountNumber: String?
        public var bankName: String?
        public var routingNumber: String?
        public var swiftCode: String?

        public init(accountNumber: String? = nil, bankName: String? = nil, routingNumber: String? = nil, swiftCode: String? = nil) {
            self.accountNumber = accountNumber
            self.bankName = bankName
            self.routingNumber = routingNumber
            self.swiftCode = swiftCode
        }
    }
}
