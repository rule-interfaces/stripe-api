public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5
public import Stripe_Types_6
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationToken: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.ConfirmationToken.Object
        public var useStripeSdk: Bool
        public var expiresAt: Int64?
        public var mandateData: Stripe.ConfirmationTokensResourceMandateData?
        public var metadata: [String: String]?
        public var paymentIntent: String?
        public var paymentMethodOptions: Stripe.ConfirmationTokensResourcePaymentMethodOptions?
        public var paymentMethodPreview: Stripe.Indirect<Stripe.ConfirmationTokensResourcePaymentMethodPreview>?
        public var returnUrl: String?
        public var setupFutureUsage: Stripe.ConfirmationToken.SetupFutureUsage?
        public var setupIntent: String?
        public var shipping: Stripe.ConfirmationTokensResourceShipping?

        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            useStripeSdk: Bool,
            expiresAt: Int64? = nil,
            mandateData: Stripe.ConfirmationTokensResourceMandateData? = nil,
            metadata: [String: String]? = nil,
            paymentIntent: String? = nil,
            paymentMethodOptions: Stripe.ConfirmationTokensResourcePaymentMethodOptions? = nil,
            paymentMethodPreview: Stripe.Indirect<Stripe.ConfirmationTokensResourcePaymentMethodPreview>? = nil,
            returnUrl: String? = nil,
            setupFutureUsage: Stripe.ConfirmationToken.SetupFutureUsage? = nil,
            setupIntent: String? = nil,
            shipping: Stripe.ConfirmationTokensResourceShipping? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.useStripeSdk = useStripeSdk
            self.expiresAt = expiresAt
            self.mandateData = mandateData
            self.metadata = metadata
            self.paymentIntent = paymentIntent
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodPreview = paymentMethodPreview
            self.returnUrl = returnUrl
            self.setupFutureUsage = setupFutureUsage
            self.setupIntent = setupIntent
            self.shipping = shipping
            self.object = .confirmationToken
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.ConfirmationToken.Object,
            useStripeSdk: Bool,
            expiresAt: Int64?,
            mandateData: Stripe.ConfirmationTokensResourceMandateData?,
            metadata: [String: String]?,
            paymentIntent: String?,
            paymentMethodOptions: Stripe.ConfirmationTokensResourcePaymentMethodOptions?,
            paymentMethodPreview: Stripe.Indirect<Stripe.ConfirmationTokensResourcePaymentMethodPreview>?,
            returnUrl: String?,
            setupFutureUsage: Stripe.ConfirmationToken.SetupFutureUsage?,
            setupIntent: String?,
            shipping: Stripe.ConfirmationTokensResourceShipping?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.useStripeSdk = useStripeSdk
            self.expiresAt = expiresAt
            self.mandateData = mandateData
            self.metadata = metadata
            self.paymentIntent = paymentIntent
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodPreview = paymentMethodPreview
            self.returnUrl = returnUrl
            self.setupFutureUsage = setupFutureUsage
            self.setupIntent = setupIntent
            self.shipping = shipping
        }
    }
}

extension Stripe.ConfirmationToken.Object {
    public var description: String { rawValue }
}

extension Stripe.ConfirmationToken.SetupFutureUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off_session": .offSession
            case "on_session": .onSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .offSession: "off_session"
        case .onSession: "on_session"
        case .other(let value): value
        }
    }
}

extension Stripe.ConfirmationToken {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case confirmationToken = "confirmation_token"
    }
}

extension Stripe.ConfirmationToken {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offSession
        case onSession
        case other(String)
    }
}
