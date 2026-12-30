public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPaymentMethodOptionsCard: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.InvoiceMandateOptionsCard?
        public var network: Stripe.SubscriptionPaymentMethodOptionsCard.Network?
        public var requestThreeDSecure: Stripe.SubscriptionPaymentMethodOptionsCard.RequestThreeDSecure?

        public init(
            mandateOptions: Stripe.InvoiceMandateOptionsCard? = nil,
            network: Stripe.SubscriptionPaymentMethodOptionsCard.Network? = nil,
            requestThreeDSecure: Stripe.SubscriptionPaymentMethodOptionsCard.RequestThreeDSecure? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.network = network
            self.requestThreeDSecure = requestThreeDSecure
        }
    }
}

extension Stripe.SubscriptionPaymentMethodOptionsCard.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amex": .amex
            case "cartes_bancaires": .cartesBancaires
            case "diners": .diners
            case "discover": .discover
            case "eftpos_au": .eftposAu
            case "girocard": .girocard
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
        case .girocard: "girocard"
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

extension Stripe.SubscriptionPaymentMethodOptionsCard.RequestThreeDSecure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "automatic": .automatic
            case "challenge": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .automatic: "automatic"
        case .challenge: "challenge"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionPaymentMethodOptionsCard {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amex
        case cartesBancaires
        case diners
        case discover
        case eftposAu
        case girocard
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

extension Stripe.SubscriptionPaymentMethodOptionsCard {
    public enum RequestThreeDSecure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case automatic
        case challenge
        case other(String)
    }
}
