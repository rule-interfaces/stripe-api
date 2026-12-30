public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiErrors: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.ApiErrors.TypeValue
        public var adviceCode: String?
        public var charge: String?
        public var code: String?
        public var declineCode: String?
        public var docUrl: String?
        public var message: String?
        public var networkAdviceCode: String?
        public var networkDeclineCode: String?
        public var param: String?
        public var paymentIntent: Stripe.Indirect<Stripe.PaymentIntent>?
        public var paymentMethod: Stripe.Indirect<Stripe.PaymentMethod>?
        public var paymentMethodType: String?
        public var requestLogUrl: String?
        public var setupIntent: Stripe.SetupIntent?
        public var source: Stripe.ApiErrors.Source?

        @inline(never)
        public init(
            type: Stripe.ApiErrors.TypeValue,
            adviceCode: String? = nil,
            charge: String? = nil,
            code: String? = nil,
            declineCode: String? = nil,
            docUrl: String? = nil,
            message: String? = nil,
            networkAdviceCode: String? = nil,
            networkDeclineCode: String? = nil,
            param: String? = nil,
            paymentIntent: Stripe.Indirect<Stripe.PaymentIntent>? = nil,
            paymentMethod: Stripe.Indirect<Stripe.PaymentMethod>? = nil,
            paymentMethodType: String? = nil,
            requestLogUrl: String? = nil,
            setupIntent: Stripe.SetupIntent? = nil,
            source: Stripe.ApiErrors.Source? = nil
        ) {
            self.type = type
            self.adviceCode = adviceCode
            self.charge = charge
            self.code = code
            self.declineCode = declineCode
            self.docUrl = docUrl
            self.message = message
            self.networkAdviceCode = networkAdviceCode
            self.networkDeclineCode = networkDeclineCode
            self.param = param
            self.paymentIntent = paymentIntent
            self.paymentMethod = paymentMethod
            self.paymentMethodType = paymentMethodType
            self.requestLogUrl = requestLogUrl
            self.setupIntent = setupIntent
            self.source = source
        }
    }
}

extension Stripe.ApiErrors.Source {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("source") { return .source(try Stripe.Source.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("card") { return .card(try Stripe.Card.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("bank_account") { return .bankAccount(try Stripe.BankAccount.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bankAccount(let value): try Stripe.BankAccount.coder.json(value)
                case .card(let value): try Stripe.Card.coder.json(value)
                case .source(let value): try Stripe.Source.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.ApiErrors.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api_error": .apiError
            case "card_error": .cardError
            case "idempotency_error": .idempotencyError
            case "invalid_request_error": .invalidRequestError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiError: "api_error"
        case .cardError: "card_error"
        case .idempotencyError: "idempotency_error"
        case .invalidRequestError: "invalid_request_error"
        case .other(let value): value
        }
    }
}

extension Stripe.ApiErrors {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case bankAccount(Stripe.BankAccount)
        indirect case card(Stripe.Card)
        indirect case source(Stripe.Source)
        case other(JSON)
    }
}

extension Stripe.ApiErrors {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiError
        case cardError
        case idempotencyError
        case invalidRequestError
        case other(String)
    }
}
