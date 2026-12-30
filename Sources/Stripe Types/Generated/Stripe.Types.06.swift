public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceTransaction: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var customer: Stripe.Expandable<Stripe.Customer>
        public var endingBalance: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.CustomerBalanceTransaction.Object
        public var type: Stripe.CustomerBalanceTransaction.TypeValue
        public var checkoutSession: Stripe.Expandable<Stripe.CheckoutSession>?
        public var creditNote: Stripe.Expandable<Stripe.CreditNote>?
        public var customerAccount: String?
        public var description: String?
        public var invoice: Stripe.Expandable<Stripe.Invoice>?
        public var metadata: [String: String]?

        public init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customer: Stripe.Expandable<Stripe.Customer>,
            endingBalance: Int64,
            id: String,
            livemode: Bool,
            type: Stripe.CustomerBalanceTransaction.TypeValue,
            checkoutSession: Stripe.Expandable<Stripe.CheckoutSession>? = nil,
            creditNote: Stripe.Expandable<Stripe.CreditNote>? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            invoice: Stripe.Expandable<Stripe.Invoice>? = nil,
            metadata: [String: String]? = nil
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.customer = customer
            self.endingBalance = endingBalance
            self.id = id
            self.livemode = livemode
            self.type = type
            self.checkoutSession = checkoutSession
            self.creditNote = creditNote
            self.customerAccount = customerAccount
            self.description = description
            self.invoice = invoice
            self.metadata = metadata
            self.object = .customerBalanceTransaction
        }

        private init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customer: Stripe.Expandable<Stripe.Customer>,
            endingBalance: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.CustomerBalanceTransaction.Object,
            type: Stripe.CustomerBalanceTransaction.TypeValue,
            checkoutSession: Stripe.Expandable<Stripe.CheckoutSession>?,
            creditNote: Stripe.Expandable<Stripe.CreditNote>?,
            customerAccount: String?,
            description: String?,
            invoice: Stripe.Expandable<Stripe.Invoice>?,
            metadata: [String: String]?
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.customer = customer
            self.endingBalance = endingBalance
            self.id = id
            self.livemode = livemode
            self.object = object
            self.type = type
            self.checkoutSession = checkoutSession
            self.creditNote = creditNote
            self.customerAccount = customerAccount
            self.description = description
            self.invoice = invoice
            self.metadata = metadata
        }
    }
}

extension Stripe.CustomerBalanceTransaction.Object {
    public var description: String { rawValue }
}

extension Stripe.CustomerBalanceTransaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adjustment": .adjustment
            case "applied_to_invoice": .appliedToInvoice
            case "checkout_session_subscription_payment": .checkoutSessionSubscriptionPayment
            case "checkout_session_subscription_payment_canceled": .checkoutSessionSubscriptionPaymentCanceled
            case "credit_note": .creditNote
            case "initial": .initial
            case "invoice_overpaid": .invoiceOverpaid
            case "invoice_too_large": .invoiceTooLarge
            case "invoice_too_small": .invoiceTooSmall
            case "migration": .migration
            case "unapplied_from_invoice": .unappliedFromInvoice
            case "unspent_receiver_credit": .unspentReceiverCredit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "adjustment"
        case .appliedToInvoice: "applied_to_invoice"
        case .checkoutSessionSubscriptionPayment: "checkout_session_subscription_payment"
        case .checkoutSessionSubscriptionPaymentCanceled: "checkout_session_subscription_payment_canceled"
        case .creditNote: "credit_note"
        case .initial: "initial"
        case .invoiceOverpaid: "invoice_overpaid"
        case .invoiceTooLarge: "invoice_too_large"
        case .invoiceTooSmall: "invoice_too_small"
        case .migration: "migration"
        case .unappliedFromInvoice: "unapplied_from_invoice"
        case .unspentReceiverCredit: "unspent_receiver_credit"
        case .other(let value): value
        }
    }
}

extension Stripe.CustomerBalanceTransaction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customerBalanceTransaction = "customer_balance_transaction"
    }
}

extension Stripe.CustomerBalanceTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case appliedToInvoice
        case checkoutSessionSubscriptionPayment
        case checkoutSessionSubscriptionPaymentCanceled
        case creditNote
        case initial
        case invoiceOverpaid
        case invoiceTooLarge
        case invoiceTooSmall
        case migration
        case unappliedFromInvoice
        case unspentReceiverCredit
        case other(String)
    }
}
