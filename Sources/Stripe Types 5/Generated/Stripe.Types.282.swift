public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard: Hashable, Sendable, JSON.Coded {
        public var authorizationCode: String?
        public var brand: Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard.Brand?
        public var checks: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks?
        public var country: String?
        public var expMonth: Int64?
        public var expYear: Int64?
        public var fingerprint: String?
        public var funding: Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard.Funding?
        public var last4: String?
        public var network: Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard.Network?
        public var networkAdviceCode: String?
        public var networkDeclineCode: String?
        public var networkToken: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceNetworkToken?
        public var networkTransactionId: String?
        public var threeDSecure: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure?

        public init(
            authorizationCode: String? = nil,
            brand: Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard.Brand? = nil,
            checks: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceChecks? = nil,
            country: String? = nil,
            expMonth: Int64? = nil,
            expYear: Int64? = nil,
            fingerprint: String? = nil,
            funding: Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard.Funding? = nil,
            last4: String? = nil,
            network: Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard.Network? = nil,
            networkAdviceCode: String? = nil,
            networkDeclineCode: String? = nil,
            networkToken: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceNetworkToken? = nil,
            networkTransactionId: String? = nil,
            threeDSecure: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceThreeDSecure? = nil
        ) {
            self.authorizationCode = authorizationCode
            self.brand = brand
            self.checks = checks
            self.country = country
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.last4 = last4
            self.network = network
            self.networkAdviceCode = networkAdviceCode
            self.networkDeclineCode = networkDeclineCode
            self.networkToken = networkToken
            self.networkTransactionId = networkTransactionId
            self.threeDSecure = threeDSecure
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard.Brand {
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

extension Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard.Funding {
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

extension Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard.Network {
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

extension Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard {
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

extension Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard {
    public enum Funding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case unknown
        case other(String)
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSourcesCard {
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
