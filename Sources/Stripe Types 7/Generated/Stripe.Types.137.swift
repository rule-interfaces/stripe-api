public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundPaymentsPaymentMethodDetailsUsBankAccount: Hashable, Sendable, JSON.Coded {
        public var network: Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount.Network
        public var accountHolderType: Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount.AccountHolderType?
        public var accountType: Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount.AccountType?
        public var bankName: String?
        public var fingerprint: String?
        public var last4: String?
        public var mandate: Stripe.Expandable<Stripe.Mandate>?
        public var routingNumber: String?

        public init(
            network: Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount.Network,
            accountHolderType: Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount.AccountHolderType? = nil,
            accountType: Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount.AccountType? = nil,
            bankName: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            mandate: Stripe.Expandable<Stripe.Mandate>? = nil,
            routingNumber: String? = nil
        ) {
            self.network = network
            self.accountHolderType = accountHolderType
            self.accountType = accountType
            self.bankName = bankName
            self.fingerprint = fingerprint
            self.last4 = last4
            self.mandate = mandate
            self.routingNumber = routingNumber
        }
    }
}

extension Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount.AccountHolderType {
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

extension Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount.AccountType {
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

extension Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "us_domestic_wire": .usDomesticWire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .usDomesticWire: "us_domestic_wire"
        case .other(let value): value
        }
    }
}

extension Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount {
    public enum AccountHolderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case company
        case individual
        case other(String)
    }
}

extension Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension Stripe.OutboundPaymentsPaymentMethodDetailsUsBankAccount {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case usDomesticWire
        case other(String)
    }
}
