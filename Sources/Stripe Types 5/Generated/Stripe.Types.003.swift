public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForwardingRequest: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.ForwardingRequest.Object
        public var paymentMethod: String
        public var replacements: [Stripe.ForwardingRequest.Replacements]
        public var metadata: [String: String]?
        public var requestContext: Stripe.ForwardedRequestContext?
        public var requestDetails: Stripe.ForwardedRequestDetails?
        public var responseDetails: Stripe.ForwardedResponseDetails?
        public var url: String?

        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            paymentMethod: String,
            replacements: [Stripe.ForwardingRequest.Replacements],
            metadata: [String: String]? = nil,
            requestContext: Stripe.ForwardedRequestContext? = nil,
            requestDetails: Stripe.ForwardedRequestDetails? = nil,
            responseDetails: Stripe.ForwardedResponseDetails? = nil,
            url: String? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.paymentMethod = paymentMethod
            self.replacements = replacements
            self.metadata = metadata
            self.requestContext = requestContext
            self.requestDetails = requestDetails
            self.responseDetails = responseDetails
            self.url = url
            self.object = .forwardingRequest
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.ForwardingRequest.Object,
            paymentMethod: String,
            replacements: [Stripe.ForwardingRequest.Replacements],
            metadata: [String: String]?,
            requestContext: Stripe.ForwardedRequestContext?,
            requestDetails: Stripe.ForwardedRequestDetails?,
            responseDetails: Stripe.ForwardedResponseDetails?,
            url: String?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.paymentMethod = paymentMethod
            self.replacements = replacements
            self.metadata = metadata
            self.requestContext = requestContext
            self.requestDetails = requestDetails
            self.responseDetails = responseDetails
            self.url = url
        }
    }
}

extension Stripe.ForwardingRequest.Object {
    public var description: String { rawValue }
}

extension Stripe.ForwardingRequest.Replacements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card_cvc": .cardCvc
            case "card_expiry": .cardExpiry
            case "card_number": .cardNumber
            case "cardholder_name": .cardholderName
            case "request_signature": .requestSignature
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardCvc: "card_cvc"
        case .cardExpiry: "card_expiry"
        case .cardNumber: "card_number"
        case .cardholderName: "cardholder_name"
        case .requestSignature: "request_signature"
        case .other(let value): value
        }
    }
}

extension Stripe.ForwardingRequest {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forwardingRequest = "forwarding.request"
    }
}

extension Stripe.ForwardingRequest {
    public enum Replacements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardCvc
        case cardExpiry
        case cardNumber
        case cardholderName
        case requestSignature
        case other(String)
    }
}
