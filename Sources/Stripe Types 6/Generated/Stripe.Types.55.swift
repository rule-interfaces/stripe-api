public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasurySharedResourceInitiatingPaymentMethodDetailsInitiatingPaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        public var billingDetails: Stripe.TreasurySharedResourceBillingDetails
        public var type: Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsInitiatingPaymentMethodDetails.TypeValue
        public var balance: String?
        public var financialAccount: Stripe.ReceivedPaymentMethodDetailsFinancialAccount?
        public var issuingCard: String?
        public var usBankAccount: Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsUsBankAccount?

        public init(
            billingDetails: Stripe.TreasurySharedResourceBillingDetails,
            type: Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsInitiatingPaymentMethodDetails.TypeValue,
            balance: String? = nil,
            financialAccount: Stripe.ReceivedPaymentMethodDetailsFinancialAccount? = nil,
            issuingCard: String? = nil,
            usBankAccount: Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsUsBankAccount? = nil
        ) {
            self.billingDetails = billingDetails
            self.type = type
            self.balance = balance
            self.financialAccount = financialAccount
            self.issuingCard = issuingCard
            self.usBankAccount = usBankAccount
        }
    }
}

extension Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsInitiatingPaymentMethodDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balance": .balance
            case "financial_account": .financialAccount
            case "issuing_card": .issuingCard
            case "stripe": .stripe
            case "us_bank_account": .usBankAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balance: "balance"
        case .financialAccount: "financial_account"
        case .issuingCard: "issuing_card"
        case .stripe: "stripe"
        case .usBankAccount: "us_bank_account"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasurySharedResourceInitiatingPaymentMethodDetailsInitiatingPaymentMethodDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balance
        case financialAccount
        case issuingCard
        case stripe
        case usBankAccount
        case other(String)
    }
}
