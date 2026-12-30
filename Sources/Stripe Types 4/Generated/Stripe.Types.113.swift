public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutCardPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var requestThreeDSecure: Stripe.CheckoutCardPaymentMethodOptions.RequestThreeDSecure
        public var captureMethod: String?
        public var installments: Stripe.CheckoutCardInstallmentsOptions?
        public var requestExtendedAuthorization: Stripe.CheckoutCardPaymentMethodOptions.RequestExtendedAuthorization?
        public var requestIncrementalAuthorization: Stripe.CheckoutCardPaymentMethodOptions.RequestIncrementalAuthorization?
        public var requestMulticapture: Stripe.CheckoutCardPaymentMethodOptions.RequestMulticapture?
        public var requestOvercapture: Stripe.CheckoutCardPaymentMethodOptions.RequestOvercapture?
        public var restrictions: Stripe.PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions?
        public var setupFutureUsage: Stripe.CheckoutCardPaymentMethodOptions.SetupFutureUsage?
        public var statementDescriptorSuffixKana: String?
        public var statementDescriptorSuffixKanji: String?

        public init(
            requestThreeDSecure: Stripe.CheckoutCardPaymentMethodOptions.RequestThreeDSecure,
            captureMethod: String? = nil,
            installments: Stripe.CheckoutCardInstallmentsOptions? = nil,
            requestExtendedAuthorization: Stripe.CheckoutCardPaymentMethodOptions.RequestExtendedAuthorization? = nil,
            requestIncrementalAuthorization: Stripe.CheckoutCardPaymentMethodOptions.RequestIncrementalAuthorization? = nil,
            requestMulticapture: Stripe.CheckoutCardPaymentMethodOptions.RequestMulticapture? = nil,
            requestOvercapture: Stripe.CheckoutCardPaymentMethodOptions.RequestOvercapture? = nil,
            restrictions: Stripe.PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions? = nil,
            setupFutureUsage: Stripe.CheckoutCardPaymentMethodOptions.SetupFutureUsage? = nil,
            statementDescriptorSuffixKana: String? = nil,
            statementDescriptorSuffixKanji: String? = nil
        ) {
            self.requestThreeDSecure = requestThreeDSecure
            self.captureMethod = captureMethod
            self.installments = installments
            self.requestExtendedAuthorization = requestExtendedAuthorization
            self.requestIncrementalAuthorization = requestIncrementalAuthorization
            self.requestMulticapture = requestMulticapture
            self.requestOvercapture = requestOvercapture
            self.restrictions = restrictions
            self.setupFutureUsage = setupFutureUsage
            self.statementDescriptorSuffixKana = statementDescriptorSuffixKana
            self.statementDescriptorSuffixKanji = statementDescriptorSuffixKanji
        }
    }
}

extension Stripe.CheckoutCardPaymentMethodOptions.RequestExtendedAuthorization {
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

extension Stripe.CheckoutCardPaymentMethodOptions.RequestIncrementalAuthorization {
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

extension Stripe.CheckoutCardPaymentMethodOptions.RequestMulticapture {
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

extension Stripe.CheckoutCardPaymentMethodOptions.RequestOvercapture {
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

extension Stripe.CheckoutCardPaymentMethodOptions.RequestThreeDSecure {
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

extension Stripe.CheckoutCardPaymentMethodOptions.SetupFutureUsage {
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

extension Stripe.CheckoutCardPaymentMethodOptions {
    public enum RequestExtendedAuthorization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ifAvailable
        case never
        case other(String)
    }
}

extension Stripe.CheckoutCardPaymentMethodOptions {
    public enum RequestIncrementalAuthorization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ifAvailable
        case never
        case other(String)
    }
}

extension Stripe.CheckoutCardPaymentMethodOptions {
    public enum RequestMulticapture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ifAvailable
        case never
        case other(String)
    }
}

extension Stripe.CheckoutCardPaymentMethodOptions {
    public enum RequestOvercapture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ifAvailable
        case never
        case other(String)
    }
}

extension Stripe.CheckoutCardPaymentMethodOptions {
    public enum RequestThreeDSecure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case automatic
        case challenge
        case other(String)
    }
}

extension Stripe.CheckoutCardPaymentMethodOptions {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}
