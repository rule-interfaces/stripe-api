public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureAuthentication: Hashable, Sendable, JSON.Coded {
        public var channel: Stripe.ThreeDSecureStandaloneResourceChannel
        public var created: Int64
        public var directoryServer: Stripe.ThreeDSecureAuthentication.DirectoryServer
        public var id: String
        public var livemode: Bool
        public var messageCategory: Stripe.ThreeDSecureAuthentication.MessageCategory
        public let object: Stripe.ThreeDSecureAuthentication.Object
        public var paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>
        public var status: Stripe.ThreeDSecureAuthentication.Status
        public var acquirerDetails: Stripe.ThreeDSecureStandaloneResourceAcquirerDetails?
        public var amount: Int64?
        public var challengeUrl: String?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var fingerprintingUrl: String?
        public var flowPreference: Stripe.ThreeDSecureStandaloneResourceFlowPreference?
        public var futureUsage: Stripe.ThreeDSecureStandaloneResourceFutureUsage?
        public var metadata: [String: String]?
        public var outcome: Stripe.ThreeDSecureAuthentication.Outcome?
        public var outcomeDetails: Stripe.ThreeDSecureStandaloneResourceOutcomeDetails?
        public var reason: Stripe.ThreeDSecureAuthentication.Reason?
        public var shippingAddress: Stripe.ThreeDSecureStandaloneResourceShippingAddress?

        @inline(never)
        public init(
            channel: Stripe.ThreeDSecureStandaloneResourceChannel,
            created: Int64,
            directoryServer: Stripe.ThreeDSecureAuthentication.DirectoryServer,
            id: String,
            livemode: Bool,
            messageCategory: Stripe.ThreeDSecureAuthentication.MessageCategory,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>,
            status: Stripe.ThreeDSecureAuthentication.Status,
            acquirerDetails: Stripe.ThreeDSecureStandaloneResourceAcquirerDetails? = nil,
            amount: Int64? = nil,
            challengeUrl: String? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            fingerprintingUrl: String? = nil,
            flowPreference: Stripe.ThreeDSecureStandaloneResourceFlowPreference? = nil,
            futureUsage: Stripe.ThreeDSecureStandaloneResourceFutureUsage? = nil,
            metadata: [String: String]? = nil,
            outcome: Stripe.ThreeDSecureAuthentication.Outcome? = nil,
            outcomeDetails: Stripe.ThreeDSecureStandaloneResourceOutcomeDetails? = nil,
            reason: Stripe.ThreeDSecureAuthentication.Reason? = nil,
            shippingAddress: Stripe.ThreeDSecureStandaloneResourceShippingAddress? = nil
        ) {
            self.channel = channel
            self.created = created
            self.directoryServer = directoryServer
            self.id = id
            self.livemode = livemode
            self.messageCategory = messageCategory
            self.paymentMethod = paymentMethod
            self.status = status
            self.acquirerDetails = acquirerDetails
            self.amount = amount
            self.challengeUrl = challengeUrl
            self.currency = currency
            self.fingerprintingUrl = fingerprintingUrl
            self.flowPreference = flowPreference
            self.futureUsage = futureUsage
            self.metadata = metadata
            self.outcome = outcome
            self.outcomeDetails = outcomeDetails
            self.reason = reason
            self.shippingAddress = shippingAddress
            self.object = .threeDSecureAuthentication
        }

        private init(
            channel: Stripe.ThreeDSecureStandaloneResourceChannel,
            created: Int64,
            directoryServer: Stripe.ThreeDSecureAuthentication.DirectoryServer,
            id: String,
            livemode: Bool,
            messageCategory: Stripe.ThreeDSecureAuthentication.MessageCategory,
            object: Stripe.ThreeDSecureAuthentication.Object,
            paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>,
            status: Stripe.ThreeDSecureAuthentication.Status,
            acquirerDetails: Stripe.ThreeDSecureStandaloneResourceAcquirerDetails?,
            amount: Int64?,
            challengeUrl: String?,
            currency: Coder::Coder.Text<ISO.`4217`.Code>?,
            fingerprintingUrl: String?,
            flowPreference: Stripe.ThreeDSecureStandaloneResourceFlowPreference?,
            futureUsage: Stripe.ThreeDSecureStandaloneResourceFutureUsage?,
            metadata: [String: String]?,
            outcome: Stripe.ThreeDSecureAuthentication.Outcome?,
            outcomeDetails: Stripe.ThreeDSecureStandaloneResourceOutcomeDetails?,
            reason: Stripe.ThreeDSecureAuthentication.Reason?,
            shippingAddress: Stripe.ThreeDSecureStandaloneResourceShippingAddress?
        ) {
            self.channel = channel
            self.created = created
            self.directoryServer = directoryServer
            self.id = id
            self.livemode = livemode
            self.messageCategory = messageCategory
            self.object = object
            self.paymentMethod = paymentMethod
            self.status = status
            self.acquirerDetails = acquirerDetails
            self.amount = amount
            self.challengeUrl = challengeUrl
            self.currency = currency
            self.fingerprintingUrl = fingerprintingUrl
            self.flowPreference = flowPreference
            self.futureUsage = futureUsage
            self.metadata = metadata
            self.outcome = outcome
            self.outcomeDetails = outcomeDetails
            self.reason = reason
            self.shippingAddress = shippingAddress
        }
    }
}

extension Stripe.ThreeDSecureAuthentication.DirectoryServer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "american_express": .americanExpress
            case "cartes_bancaires": .cartesBancaires
            case "discover": .discover
            case "mastercard": .mastercard
            case "visa": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .americanExpress: "american_express"
        case .cartesBancaires: "cartes_bancaires"
        case .discover: "discover"
        case .mastercard: "mastercard"
        case .visa: "visa"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureAuthentication.MessageCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "non_payment_authentication": .nonPaymentAuthentication
            case "payment_authentication": .paymentAuthentication
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonPaymentAuthentication: "non_payment_authentication"
        case .paymentAuthentication: "payment_authentication"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureAuthentication.Object {
    public var description: String { rawValue }
}

extension Stripe.ThreeDSecureAuthentication.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abandoned": .abandoned
            case "attempt_acknowledged": .attemptAcknowledged
            case "authenticated": .authenticated
            case "canceled": .canceled
            case "denied": .denied
            case "informational": .informational
            case "internal_error": .internalError
            case "not_supported": .notSupported
            case "not_triggered": .notTriggered
            case "processing_error": .processingError
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abandoned: "abandoned"
        case .attemptAcknowledged: "attempt_acknowledged"
        case .authenticated: "authenticated"
        case .canceled: "canceled"
        case .denied: "denied"
        case .informational: "informational"
        case .internalError: "internal_error"
        case .notSupported: "not_supported"
        case .notTriggered: "not_triggered"
        case .processingError: "processing_error"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureAuthentication.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cardholder_authentication": .cardholderAuthentication
            case "issuer_requested": .issuerRequested
            case "liability_shift": .liabilityShift
            case "processing_costs": .processingCosts
            case "regulatory_compliance": .regulatoryCompliance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardholderAuthentication: "cardholder_authentication"
        case .issuerRequested: "issuer_requested"
        case .liabilityShift: "liability_shift"
        case .processingCosts: "processing_costs"
        case .regulatoryCompliance: "regulatory_compliance"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureAuthentication.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "error": .error
            case "failed": .failed
            case "requires_challenge": .requiresChallenge
            case "requires_submission": .requiresSubmission
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .error: "error"
        case .failed: "failed"
        case .requiresChallenge: "requires_challenge"
        case .requiresSubmission: "requires_submission"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureAuthentication {
    public enum DirectoryServer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case americanExpress
        case cartesBancaires
        case discover
        case mastercard
        case visa
        case other(String)
    }
}

extension Stripe.ThreeDSecureAuthentication {
    public enum MessageCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonPaymentAuthentication
        case paymentAuthentication
        case other(String)
    }
}

extension Stripe.ThreeDSecureAuthentication {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threeDSecureAuthentication = "three_d_secure.authentication"
    }
}

extension Stripe.ThreeDSecureAuthentication {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abandoned
        case attemptAcknowledged
        case authenticated
        case canceled
        case denied
        case informational
        case internalError
        case notSupported
        case notTriggered
        case processingError
        case rejected
        case other(String)
    }
}

extension Stripe.ThreeDSecureAuthentication {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardholderAuthentication
        case issuerRequested
        case liabilityShift
        case processingCosts
        case regulatoryCompliance
        case other(String)
    }
}

extension Stripe.ThreeDSecureAuthentication {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case error
        case failed
        case requiresChallenge
        case requiresSubmission
        case succeeded
        case other(String)
    }
}
