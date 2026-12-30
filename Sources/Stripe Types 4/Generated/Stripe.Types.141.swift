public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingInstructionsBankTransferSortCodeRecord: Hashable, Sendable, JSON.Coded {
        public var accountHolderAddress: Stripe.Address
        public var accountHolderName: String
        public var accountNumber: String
        public var bankAddress: Stripe.Address
        public var sortCode: String

        public init(accountHolderAddress: Stripe.Address, accountHolderName: String, accountNumber: String, bankAddress: Stripe.Address, sortCode: String) {
            self.accountHolderAddress = accountHolderAddress
            self.accountHolderName = accountHolderName
            self.accountNumber = accountNumber
            self.bankAddress = bankAddress
            self.sortCode = sortCode
        }
    }
}
