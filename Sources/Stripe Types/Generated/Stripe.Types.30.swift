public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundPaymentsPaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        public var billingDetails: Stripe.TreasurySharedResourceBillingDetails
        public var type: Stripe.OutboundPaymentsPaymentMethodDetails.TypeValue
        public var financialAccount: Stripe.OutboundPaymentsPaymentMethodDetailsFinancialAccount?
        public var usBankAccount: Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount?

        public init(
            billingDetails: Stripe.TreasurySharedResourceBillingDetails,
            type: Stripe.OutboundPaymentsPaymentMethodDetails.TypeValue,
            financialAccount: Stripe.OutboundPaymentsPaymentMethodDetailsFinancialAccount? = nil,
            usBankAccount: Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount? = nil
        ) {
            self.billingDetails = billingDetails
            self.type = type
            self.financialAccount = financialAccount
            self.usBankAccount = usBankAccount
        }
    }
}

extension Stripe.OutboundPaymentsPaymentMethodDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "financial_account": .financialAccount
            case "us_bank_account": .usBankAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .financialAccount: "financial_account"
        case .usBankAccount: "us_bank_account"
        case .other(let value): value
        }
    }
}

extension Stripe.OutboundPaymentsPaymentMethodDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case financialAccount
        case usBankAccount
        case other(String)
    }
}
