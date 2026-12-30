public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingInstructionsBankTransferIbanRecord: Hashable, Sendable, JSON.Coded {
        public var accountHolderAddress: Stripe.Address
        public var accountHolderName: String
        public var bankAddress: Stripe.Address
        public var bic: String
        public var country: String
        public var iban: String

        public init(accountHolderAddress: Stripe.Address, accountHolderName: String, bankAddress: Stripe.Address, bic: String, country: String, iban: String) {
            self.accountHolderAddress = accountHolderAddress
            self.accountHolderName = accountHolderName
            self.bankAddress = bankAddress
            self.bic = bic
            self.country = country
            self.iban = iban
        }
    }
}
