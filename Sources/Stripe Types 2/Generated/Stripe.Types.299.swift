public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountsResourceAbaRecord: Hashable, Sendable, JSON.Coded {
        public var accountHolderName: String
        public var accountNumberLast4: String
        public var bankName: String
        public var routingNumber: String
        public var accountNumber: String?

        public init(accountHolderName: String, accountNumberLast4: String, bankName: String, routingNumber: String, accountNumber: String? = nil) {
            self.accountHolderName = accountHolderName
            self.accountNumberLast4 = accountNumberLast4
            self.bankName = bankName
            self.routingNumber = routingNumber
            self.accountNumber = accountNumber
        }
    }
}
