public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingInstructionsBankTransferAbaRecord: Hashable, Sendable, JSON.Coded {
        public var accountHolderAddress: Stripe.Address
        public var accountHolderName: String
        public var accountNumber: String
        public var accountType: String
        public var bankAddress: Stripe.Address
        public var bankName: String
        public var routingNumber: String

        public init(accountHolderAddress: Stripe.Address, accountHolderName: String, accountNumber: String, accountType: String, bankAddress: Stripe.Address, bankName: String, routingNumber: String) {
            self.accountHolderAddress = accountHolderAddress
            self.accountHolderName = accountHolderName
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.bankAddress = bankAddress
            self.bankName = bankName
            self.routingNumber = routingNumber
        }
    }
}
