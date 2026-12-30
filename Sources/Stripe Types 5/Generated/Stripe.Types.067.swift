public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodUsBankAccount: Hashable, Sendable, JSON.Coded {
        public var accountHolderType: Stripe.PaymentMethodUsBankAccount.AccountHolderType?
        public var accountType: Stripe.PaymentMethodUsBankAccount.AccountType?
        public var bankName: String?
        public var financialConnectionsAccount: String?
        public var fingerprint: String?
        public var last4: String?
        public var networks: Stripe.UsBankAccountNetworks?
        public var routingNumber: String?
        public var statusDetails: Stripe.PaymentMethodUsBankAccountStatusDetails?

        public init(
            accountHolderType: Stripe.PaymentMethodUsBankAccount.AccountHolderType? = nil,
            accountType: Stripe.PaymentMethodUsBankAccount.AccountType? = nil,
            bankName: String? = nil,
            financialConnectionsAccount: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            networks: Stripe.UsBankAccountNetworks? = nil,
            routingNumber: String? = nil,
            statusDetails: Stripe.PaymentMethodUsBankAccountStatusDetails? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountType = accountType
            self.bankName = bankName
            self.financialConnectionsAccount = financialConnectionsAccount
            self.fingerprint = fingerprint
            self.last4 = last4
            self.networks = networks
            self.routingNumber = routingNumber
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.PaymentMethodUsBankAccount.AccountHolderType {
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

extension Stripe.PaymentMethodUsBankAccount.AccountType {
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

extension Stripe.PaymentMethodUsBankAccount {
    public enum AccountHolderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case company
        case individual
        case other(String)
    }
}

extension Stripe.PaymentMethodUsBankAccount {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}
