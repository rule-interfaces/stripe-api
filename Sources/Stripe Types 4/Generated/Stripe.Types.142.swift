public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingInstructionsBankTransferSpeiRecord: Hashable, Sendable, JSON.Coded {
        public var accountHolderAddress: Stripe.Address
        public var accountHolderName: String
        public var bankAddress: Stripe.Address
        public var bankCode: String
        public var bankName: String
        public var clabe: String

        public init(accountHolderAddress: Stripe.Address, accountHolderName: String, bankAddress: Stripe.Address, bankCode: String, bankName: String, clabe: String) {
            self.accountHolderAddress = accountHolderAddress
            self.accountHolderName = accountHolderName
            self.bankAddress = bankAddress
            self.bankCode = bankCode
            self.bankName = bankName
            self.clabe = clabe
        }
    }
}
