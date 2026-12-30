public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails: Hashable, Sendable, JSON.Coded {
        public var authorizationCode: String?
        public var brand: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.Brand?
        public var captureBefore: Int64?
        public var checks: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks?
        public var country: String?
        public var expMonth: Int64?
        public var expYear: Int64?
        public var fingerprint: String?
        public var funding: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.Funding?
        public var installments: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceInstallments?
        public var last4: String?
        public var network: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.Network?
        public var networkAdviceCode: String?
        public var networkDeclineCode: String?
        public var networkToken: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceNetworkToken?
        public var networkTransactionId: String?
        public var storedCredentialUsage: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.StoredCredentialUsage?
        public var threeDSecure: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure?
        public var wallet: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWallet?

        public init(
            authorizationCode: String? = nil,
            brand: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.Brand? = nil,
            captureBefore: Int64? = nil,
            checks: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks? = nil,
            country: String? = nil,
            expMonth: Int64? = nil,
            expYear: Int64? = nil,
            fingerprint: String? = nil,
            funding: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.Funding? = nil,
            installments: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceInstallments? = nil,
            last4: String? = nil,
            network: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.Network? = nil,
            networkAdviceCode: String? = nil,
            networkDeclineCode: String? = nil,
            networkToken: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceNetworkToken? = nil,
            networkTransactionId: String? = nil,
            storedCredentialUsage: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.StoredCredentialUsage? = nil,
            threeDSecure: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure? = nil,
            wallet: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWallet? = nil
        ) {
            self.authorizationCode = authorizationCode
            self.brand = brand
            self.captureBefore = captureBefore
            self.checks = checks
            self.country = country
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.installments = installments
            self.last4 = last4
            self.network = network
            self.networkAdviceCode = networkAdviceCode
            self.networkDeclineCode = networkDeclineCode
            self.networkToken = networkToken
            self.networkTransactionId = networkTransactionId
            self.storedCredentialUsage = storedCredentialUsage
            self.threeDSecure = threeDSecure
            self.wallet = wallet
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.Brand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amex": .amex
            case "cartes_bancaires": .cartesBancaires
            case "diners": .diners
            case "discover": .discover
            case "eftpos_au": .eftposAu
            case "interac": .interac
            case "jcb": .jcb
            case "link": .link
            case "mastercard": .mastercard
            case "unionpay": .unionpay
            case "unknown": .unknown
            case "visa": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amex: "amex"
        case .cartesBancaires: "cartes_bancaires"
        case .diners: "diners"
        case .discover: "discover"
        case .eftposAu: "eftpos_au"
        case .interac: "interac"
        case .jcb: "jcb"
        case .link: "link"
        case .mastercard: "mastercard"
        case .unionpay: "unionpay"
        case .unknown: "unknown"
        case .visa: "visa"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.Funding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "debit": .debit
            case "prepaid": .prepaid
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .debit: "debit"
        case .prepaid: "prepaid"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amex": .amex
            case "cartes_bancaires": .cartesBancaires
            case "diners": .diners
            case "discover": .discover
            case "eftpos_au": .eftposAu
            case "interac": .interac
            case "jcb": .jcb
            case "link": .link
            case "mastercard": .mastercard
            case "unionpay": .unionpay
            case "unknown": .unknown
            case "visa": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amex: "amex"
        case .cartesBancaires: "cartes_bancaires"
        case .diners: "diners"
        case .discover: "discover"
        case .eftposAu: "eftpos_au"
        case .interac: "interac"
        case .jcb: "jcb"
        case .link: "link"
        case .mastercard: "mastercard"
        case .unionpay: "unionpay"
        case .unknown: "unknown"
        case .visa: "visa"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails.StoredCredentialUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "installment": .installment
            case "recurring": .recurring
            case "unscheduled": .unscheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installment: "installment"
        case .recurring: "recurring"
        case .unscheduled: "unscheduled"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails {
    public enum Brand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amex
        case cartesBancaires
        case diners
        case discover
        case eftposAu
        case interac
        case jcb
        case link
        case mastercard
        case unionpay
        case unknown
        case visa
        case other(String)
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails {
    public enum Funding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case unknown
        case other(String)
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amex
        case cartesBancaires
        case diners
        case discover
        case eftposAu
        case interac
        case jcb
        case link
        case mastercard
        case unionpay
        case unknown
        case visa
        case other(String)
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails {
    public enum StoredCredentialUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
        case other(String)
    }
}
