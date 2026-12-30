public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptionsCard: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?
        public var installments: Stripe.PaymentMethodOptionsCardInstallments?
        public var mandateOptions: Stripe.PaymentMethodOptionsCardMandateOptions?
        public var network: Stripe.PaymentIntentPaymentMethodOptionsCard.Network?
        public var requestExtendedAuthorization: Stripe.PaymentIntentPaymentMethodOptionsCard.RequestExtendedAuthorization?
        public var requestIncrementalAuthorization: Stripe.PaymentIntentPaymentMethodOptionsCard.RequestIncrementalAuthorization?
        public var requestMulticapture: Stripe.PaymentIntentPaymentMethodOptionsCard.RequestMulticapture?
        public var requestOvercapture: Stripe.PaymentIntentPaymentMethodOptionsCard.RequestOvercapture?
        public var requestThreeDSecure: Stripe.PaymentIntentPaymentMethodOptionsCard.RequestThreeDSecure?
        public var requireCvcRecollection: Bool?
        public var setupCredentialUsage: Stripe.PaymentIntentPaymentMethodOptionsCard.SetupCredentialUsage?
        public var setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsCard.SetupFutureUsage?
        public var statementDescriptorSuffixKana: String?
        public var statementDescriptorSuffixKanji: String?
        public var storedCredentialUsage: Stripe.PaymentIntentPaymentMethodOptionsCard.StoredCredentialUsage?

        public init(
            captureMethod: String? = nil,
            installments: Stripe.PaymentMethodOptionsCardInstallments? = nil,
            mandateOptions: Stripe.PaymentMethodOptionsCardMandateOptions? = nil,
            network: Stripe.PaymentIntentPaymentMethodOptionsCard.Network? = nil,
            requestExtendedAuthorization: Stripe.PaymentIntentPaymentMethodOptionsCard.RequestExtendedAuthorization? = nil,
            requestIncrementalAuthorization: Stripe.PaymentIntentPaymentMethodOptionsCard.RequestIncrementalAuthorization? = nil,
            requestMulticapture: Stripe.PaymentIntentPaymentMethodOptionsCard.RequestMulticapture? = nil,
            requestOvercapture: Stripe.PaymentIntentPaymentMethodOptionsCard.RequestOvercapture? = nil,
            requestThreeDSecure: Stripe.PaymentIntentPaymentMethodOptionsCard.RequestThreeDSecure? = nil,
            requireCvcRecollection: Bool? = nil,
            setupCredentialUsage: Stripe.PaymentIntentPaymentMethodOptionsCard.SetupCredentialUsage? = nil,
            setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsCard.SetupFutureUsage? = nil,
            statementDescriptorSuffixKana: String? = nil,
            statementDescriptorSuffixKanji: String? = nil,
            storedCredentialUsage: Stripe.PaymentIntentPaymentMethodOptionsCard.StoredCredentialUsage? = nil
        ) {
            self.captureMethod = captureMethod
            self.installments = installments
            self.mandateOptions = mandateOptions
            self.network = network
            self.requestExtendedAuthorization = requestExtendedAuthorization
            self.requestIncrementalAuthorization = requestIncrementalAuthorization
            self.requestMulticapture = requestMulticapture
            self.requestOvercapture = requestOvercapture
            self.requestThreeDSecure = requestThreeDSecure
            self.requireCvcRecollection = requireCvcRecollection
            self.setupCredentialUsage = setupCredentialUsage
            self.setupFutureUsage = setupFutureUsage
            self.statementDescriptorSuffixKana = statementDescriptorSuffixKana
            self.statementDescriptorSuffixKanji = statementDescriptorSuffixKanji
            self.storedCredentialUsage = storedCredentialUsage
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard.Network {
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

extension Stripe.PaymentIntentPaymentMethodOptionsCard.RequestExtendedAuthorization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "if_available": .ifAvailable
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ifAvailable: "if_available"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard.RequestIncrementalAuthorization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "if_available": .ifAvailable
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ifAvailable: "if_available"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard.RequestMulticapture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "if_available": .ifAvailable
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ifAvailable: "if_available"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard.RequestOvercapture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "if_available": .ifAvailable
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ifAvailable: "if_available"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard.RequestThreeDSecure {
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

extension Stripe.PaymentIntentPaymentMethodOptionsCard.SetupCredentialUsage {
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

extension Stripe.PaymentIntentPaymentMethodOptionsCard.SetupFutureUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "off_session": .offSession
            case "on_session": .onSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .offSession: "off_session"
        case .onSession: "on_session"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard.StoredCredentialUsage {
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

extension Stripe.PaymentIntentPaymentMethodOptionsCard {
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

extension Stripe.PaymentIntentPaymentMethodOptionsCard {
    public enum RequestExtendedAuthorization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ifAvailable
        case never
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard {
    public enum RequestIncrementalAuthorization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ifAvailable
        case never
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard {
    public enum RequestMulticapture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ifAvailable
        case never
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard {
    public enum RequestOvercapture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ifAvailable
        case never
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard {
    public enum RequestThreeDSecure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case automatic
        case challenge
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard {
    public enum SetupCredentialUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsCard {
    public enum StoredCredentialUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installment
        case recurring
        case unscheduled
        case other(String)
    }
}
