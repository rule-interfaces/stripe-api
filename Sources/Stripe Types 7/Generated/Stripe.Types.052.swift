public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCreditGrantsResourceBalanceCredit: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.BillingCreditGrantsResourceAmount
        public var type: Stripe.BillingCreditGrantsResourceBalanceCredit.TypeValue
        public var creditsApplicationInvoiceVoided: Stripe.BillingCreditGrantsResourceBalanceCreditsApplicationInvoiceVoided?

        public init(
            amount: Stripe.BillingCreditGrantsResourceAmount,
            type: Stripe.BillingCreditGrantsResourceBalanceCredit.TypeValue,
            creditsApplicationInvoiceVoided: Stripe.BillingCreditGrantsResourceBalanceCreditsApplicationInvoiceVoided? = nil
        ) {
            self.amount = amount
            self.type = type
            self.creditsApplicationInvoiceVoided = creditsApplicationInvoiceVoided
        }
    }
}

extension Stripe.BillingCreditGrantsResourceBalanceCredit.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credits_application_invoice_voided": .creditsApplicationInvoiceVoided
            case "credits_granted": .creditsGranted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditsApplicationInvoiceVoided: "credits_application_invoice_voided"
        case .creditsGranted: "credits_granted"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingCreditGrantsResourceBalanceCredit {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditsApplicationInvoiceVoided
        case creditsGranted
        case other(String)
    }
}
