public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundTransfersPaymentMethodDetailsUsBankAccount: Hashable, Sendable, JSON.Coded {
        public let network: Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount.Network
        public var accountHolderType: Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount.AccountHolderType?
        public var accountType: Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount.AccountType?
        public var bankName: String?
        public var fingerprint: String?
        public var last4: String?
        public var mandate: Stripe.Expandable<Stripe.Mandate>?
        public var routingNumber: String?

        public init(
            accountHolderType: Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount.AccountHolderType? = nil,
            accountType: Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount.AccountType? = nil,
            bankName: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            mandate: Stripe.Expandable<Stripe.Mandate>? = nil,
            routingNumber: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountType = accountType
            self.bankName = bankName
            self.fingerprint = fingerprint
            self.last4 = last4
            self.mandate = mandate
            self.routingNumber = routingNumber
            self.network = .ach
        }

        private init(
            network: Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount.Network,
            accountHolderType: Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount.AccountHolderType?,
            accountType: Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount.AccountType?,
            bankName: String?,
            fingerprint: String?,
            last4: String?,
            mandate: Stripe.Expandable<Stripe.Mandate>?,
            routingNumber: String?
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

extension Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount.AccountHolderType {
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

extension Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount.AccountType {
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

extension Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount.Network {
    public var description: String { rawValue }
}

extension Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount {
    public enum AccountHolderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case company
        case individual
        case other(String)
    }
}

extension Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount {
    public enum Network: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ach
    }
}
