public import Coder
import Coder_Macros
public import Form
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
import JSON
import JSON_ISO_4217
public import Stripe_Types
public import Stripe_Types_1

extension StripeContracts9.TestHelpers.Issuing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settlements: Settlements.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts9.TestHelpers.Issuing.Settlements.Request.CreateHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.Settlements.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.IssuingSettlement
            func complete(
                settlement: String,
                _ headers: StripeContracts9.TestHelpers.Issuing.Settlements.Request.CompleteHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.Settlements.Request.Complete
            ) async throws(Stripe.Failure) -> Stripe.IssuingSettlement
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements: HTTP.Interface {}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/settlements"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.Settlements.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.Settlements.Request.Create.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Complete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/settlements"
        \.settlement
        "complete"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.Settlements.Request.CompleteHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.Settlements.Request.Complete.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var bin: String
        public var clearingDate: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var netTotalAmount: Int64
        public var expand: [String]?
        public var interchangeFeesAmount: Int64?
        public var network: StripeContracts9.TestHelpers.Issuing.Settlements.Request.Create.Network?
        public var networkSettlementIdentifier: String?
        public var transactionAmount: Int64?
        public var transactionCount: Int64?

        public init(
            bin: String,
            clearingDate: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            netTotalAmount: Int64,
            expand: [String]? = nil,
            interchangeFeesAmount: Int64? = nil,
            network: StripeContracts9.TestHelpers.Issuing.Settlements.Request.Create.Network? = nil,
            networkSettlementIdentifier: String? = nil,
            transactionAmount: Int64? = nil,
            transactionCount: Int64? = nil
        ) {
            self.bin = bin
            self.clearingDate = clearingDate
            self.currency = currency
            self.netTotalAmount = netTotalAmount
            self.expand = expand
            self.interchangeFeesAmount = interchangeFeesAmount
            self.network = network
            self.networkSettlementIdentifier = networkSettlementIdentifier
            self.transactionAmount = transactionAmount
            self.transactionCount = transactionCount
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Request {
    public struct CompleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Request {
    @Form(keys: .snake)
    public struct Complete: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Request.Create.Network {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Request.Create {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case maestro
        case visa
    }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Request.CompleteHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.Settlements.Request.CompleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
