public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordUsBankAccount: Hashable, Sendable, JSON.Coded {
        public var accountHolderType: Stripe.PaymentMethodDetailsPaymentRecordUsBankAccount.AccountHolderType?
        public var accountType: Stripe.PaymentMethodDetailsPaymentRecordUsBankAccount.AccountType?
        public var bankName: String?
        public var expectedDebitDate: String?
        public var fingerprint: String?
        public var last4: String?
        public var mandate: Stripe.Expandable<Stripe.Mandate>?
        public var paymentReference: String?
        public var routingNumber: String?

        public init(
            accountHolderType: Stripe.PaymentMethodDetailsPaymentRecordUsBankAccount.AccountHolderType? = nil,
            accountType: Stripe.PaymentMethodDetailsPaymentRecordUsBankAccount.AccountType? = nil,
            bankName: String? = nil,
            expectedDebitDate: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            mandate: Stripe.Expandable<Stripe.Mandate>? = nil,
            paymentReference: String? = nil,
            routingNumber: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountType = accountType
            self.bankName = bankName
            self.expectedDebitDate = expectedDebitDate
            self.fingerprint = fingerprint
            self.last4 = last4
            self.mandate = mandate
            self.paymentReference = paymentReference
            self.routingNumber = routingNumber
        }
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordUsBankAccount.AccountHolderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "company": .company
            case "individual": .individual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .company: "company"
        case .individual: "individual"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordUsBankAccount.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "savings": .savings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .savings: "savings"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordUsBankAccount {
    public enum AccountHolderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case company
        case individual
        case other(String)
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordUsBankAccount {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}
