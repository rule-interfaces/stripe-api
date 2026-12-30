public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingInstructions: Hashable, Sendable, JSON.Coded {
        public var bankTransfer: Stripe.FundingInstructionsBankTransfer
        public var currency: String
        public let fundingType: Stripe.FundingInstructions.FundingType
        public var livemode: Bool
        public let object: Stripe.FundingInstructions.Object

        public init(bankTransfer: Stripe.FundingInstructionsBankTransfer, currency: String, livemode: Bool) {
            self.bankTransfer = bankTransfer
            self.currency = currency
            self.livemode = livemode
            self.fundingType = .bankTransfer
            self.object = .fundingInstructions
        }

        private init(
            bankTransfer: Stripe.FundingInstructionsBankTransfer,
            currency: String,
            fundingType: Stripe.FundingInstructions.FundingType,
            livemode: Bool,
            object: Stripe.FundingInstructions.Object
        ) {
            self.bankTransfer = bankTransfer
            self.currency = currency
            self.fundingType = fundingType
            self.livemode = livemode
            self.object = object
        }
    }
}

extension Stripe.FundingInstructions.FundingType {
    public var description: String { rawValue }
}

extension Stripe.FundingInstructions.Object {
    public var description: String { rawValue }
}

extension Stripe.FundingInstructions {
    public enum FundingType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bankTransfer = "bank_transfer"
    }
}

extension Stripe.FundingInstructions {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fundingInstructions = "funding_instructions"
    }
}
