public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingInstructionsBankTransferZenginRecord: Hashable, Sendable, JSON.Coded {
        public var accountHolderAddress: Stripe.Address
        public var bankAddress: Stripe.Address
        public var accountHolderName: String?
        public var accountNumber: String?
        public var accountType: String?
        public var bankCode: String?
        public var bankName: String?
        public var branchCode: String?
        public var branchName: String?

        public init(
            accountHolderAddress: Stripe.Address,
            bankAddress: Stripe.Address,
            accountHolderName: String? = nil,
            accountNumber: String? = nil,
            accountType: String? = nil,
            bankCode: String? = nil,
            bankName: String? = nil,
            branchCode: String? = nil,
            branchName: String? = nil
        ) {
            self.accountHolderAddress = accountHolderAddress
            self.bankAddress = bankAddress
            self.accountHolderName = accountHolderName
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.bankCode = bankCode
            self.bankName = bankName
            self.branchCode = branchCode
            self.branchName = branchName
        }
    }
}
