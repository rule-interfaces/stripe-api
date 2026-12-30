import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Stripe_Types
public import Stripe_Types_1

extension StripeContracts9.TestHelpers.Terminal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Readers: Readers.Interface, Sendable {
        public protocol Interface {
            func presentPaymentMethod(
                reader: String,
                _ headers: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethodHeaders,
                _ request: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod
            ) async throws(Stripe.Failure) -> StripeContracts9.TestHelpers.Terminal.Readers.Reply.PresentPaymentMethod
            func succeedInputCollection(
                reader: String,
                _ headers: StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollectionHeaders,
                _ request: StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollection
            ) async throws(Stripe.Failure) -> Stripe.TerminalReader
            func timeoutInputCollection(
                reader: String,
                _ headers: StripeContracts9.TestHelpers.Terminal.Readers.Request.TimeoutInputCollectionHeaders,
                _ request: StripeContracts9.TestHelpers.Terminal.Readers.Request.TimeoutInputCollection
            ) async throws(Stripe.Failure) -> Stripe.TerminalReader
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers: HTTP.Interface {}

extension StripeContracts9.TestHelpers.Terminal.Readers.PresentPaymentMethod: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/terminal/readers"
        \.reader
        "present_payment_method"
        HTTP.Header.record(StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethodHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.self)
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.SucceedInputCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/terminal/readers"
        \.reader
        "succeed_input_collection"
        HTTP.Header.record(StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollectionHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollection.self)
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.TimeoutInputCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/terminal/readers"
        \.reader
        "timeout_input_collection"
        HTTP.Header.record(StripeContracts9.TestHelpers.Terminal.Readers.Request.TimeoutInputCollectionHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Terminal.Readers.Request.TimeoutInputCollection.self)
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request {
    public struct PresentPaymentMethodHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct PresentPaymentMethod: Hashable, Sendable, Form.Coded {
        public var amountTip: Int64?
        public var card: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.Card?
        public var cardPresent: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.CardPresent?
        public var expand: [String]?
        public var interacPresent: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.InteracPresent?
        public var type: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.TypeValue?

        public init(
            amountTip: Int64? = nil,
            card: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.Card? = nil,
            cardPresent: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.CardPresent? = nil,
            expand: [String]? = nil,
            interacPresent: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.InteracPresent? = nil,
            type: StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.TypeValue? = nil
        ) {
            self.amountTip = amountTip
            self.card = card
            self.cardPresent = cardPresent
            self.expand = expand
            self.interacPresent = interacPresent
            self.type = type
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request {
    public struct SucceedInputCollectionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct SucceedInputCollection: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var skipNonRequiredInputs: StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollection.SkipNonRequiredInputs?

        public init(expand: [String]? = nil, skipNonRequiredInputs: StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollection.SkipNonRequiredInputs? = nil) {
            self.expand = expand
            self.skipNonRequiredInputs = skipNonRequiredInputs
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request {
    public struct TimeoutInputCollectionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request {
    @Form(keys: .snake)
    public struct TimeoutInputCollection: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers {
    public enum Reply {}
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Reply {
    public enum PresentPaymentMethod: Hashable, Sendable, JSON.Coded {
        indirect case terminalReader(Stripe.TerminalReader)
        indirect case deletedTerminalReader(Stripe.DeletedTerminalReader)
        case other(JSON)
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethodHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethodHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var expMonth: Int64
        public var expYear: Int64
        public var number: String
        public var cvc: String?

        public init(expMonth: Int64, expYear: Int64, number: String, cvc: String? = nil) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.number = number
            self.cvc = cvc
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod {
    @Form(keys: .snake)
    public struct CardPresent: Hashable, Sendable, Form.Coded {
        public var number: String?

        public init(number: String? = nil) {
            self.number = number
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod {
    @Form(keys: .snake)
    public struct InteracPresent: Hashable, Sendable, Form.Coded {
        public var number: String?

        public init(number: String? = nil) {
            self.number = number
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.PresentPaymentMethod {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case cardPresent = "card_present"
        case interacPresent = "interac_present"
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Reply.PresentPaymentMethod {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("terminal.reader") {
                    return .deletedTerminalReader(try Stripe.DeletedTerminalReader.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("terminal.reader") { return .terminalReader(try Stripe.TerminalReader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .terminalReader(let value): try Stripe.TerminalReader.coder.json(value)
                case .deletedTerminalReader(let value): try Stripe.DeletedTerminalReader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollectionHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollectionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollection.SkipNonRequiredInputs {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.SucceedInputCollection {
    public enum SkipNonRequiredInputs: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case none
    }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.TimeoutInputCollectionHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Terminal.Readers.Request.TimeoutInputCollectionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
