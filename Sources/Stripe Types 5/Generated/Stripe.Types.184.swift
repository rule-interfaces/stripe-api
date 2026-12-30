public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentTypeSpecificPaymentMethodOptionsClient: Hashable, Sendable, JSON.Coded {
        public var captureMethod: Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.CaptureMethod?
        public var installments: Stripe.PaymentFlowsInstallmentOptions?
        public var mandateOptions: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto?
        public var requestIncrementalAuthorizationSupport: Bool?
        public var requireCvcRecollection: Bool?
        public var routing: Stripe.PaymentMethodOptionsCardPresentRouting?
        public var setupFutureUsage: Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.SetupFutureUsage?
        public var verificationMethod: Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.VerificationMethod?

        public init(
            captureMethod: Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.CaptureMethod? = nil,
            installments: Stripe.PaymentFlowsInstallmentOptions? = nil,
            mandateOptions: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto? = nil,
            requestIncrementalAuthorizationSupport: Bool? = nil,
            requireCvcRecollection: Bool? = nil,
            routing: Stripe.PaymentMethodOptionsCardPresentRouting? = nil,
            setupFutureUsage: Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.SetupFutureUsage? = nil,
            verificationMethod: Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.VerificationMethod? = nil
        ) {
            self.captureMethod = captureMethod
            self.installments = installments
            self.mandateOptions = mandateOptions
            self.requestIncrementalAuthorizationSupport = requestIncrementalAuthorizationSupport
            self.requireCvcRecollection = requireCvcRecollection
            self.routing = routing
            self.setupFutureUsage = setupFutureUsage
            self.verificationMethod = verificationMethod
        }
    }
}

extension Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.CaptureMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic_delayed": .automaticDelayed
            case "manual": .manual
            case "manual_preferred": .manualPreferred
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automaticDelayed: "automatic_delayed"
        case .manual: "manual"
        case .manualPreferred: "manual_preferred"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.SetupFutureUsage {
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

extension Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient.VerificationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "instant": .instant
            case "microdeposits": .microdeposits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .instant: "instant"
        case .microdeposits: "microdeposits"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient {
    public enum CaptureMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automaticDelayed
        case manual
        case manualPreferred
        case other(String)
    }
}

extension Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}

extension Stripe.PaymentIntentTypeSpecificPaymentMethodOptionsClient {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
        case other(String)
    }
}
