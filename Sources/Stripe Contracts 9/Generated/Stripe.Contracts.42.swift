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
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types

extension StripeContracts9.Treasury {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutboundTransfers: OutboundTransfers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts9.Treasury.OutboundTransfers.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Treasury.OutboundTransfers.Reply.List
            func create(
                _ headers: StripeContracts9.Treasury.OutboundTransfers.Request.CreateHeaders,
                _ request: StripeContracts9.Treasury.OutboundTransfers.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer
            func get(outboundTransfer: String, _ query: StripeContracts9.Treasury.OutboundTransfers.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer
            func cancel(
                outboundTransfer: String,
                _ headers: StripeContracts9.Treasury.OutboundTransfers.Request.CancelHeaders,
                _ request: StripeContracts9.Treasury.OutboundTransfers.Request.Cancel
            ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers: HTTP.Interface {}

extension StripeContracts9.Treasury.OutboundTransfers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/outbound_transfers"
        HTTP.Query.form(StripeContracts9.Treasury.OutboundTransfers.Request.ListQuery.self)
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/outbound_transfers"
        HTTP.Header.record(StripeContracts9.Treasury.OutboundTransfers.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.OutboundTransfers.Request.Create.self)
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/outbound_transfers"
        \.outboundTransfer
        HTTP.Query.form(StripeContracts9.Treasury.OutboundTransfers.Request.GetQuery.self)
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/outbound_transfers"
        \.outboundTransfer
        "cancel"
        HTTP.Header.record(StripeContracts9.Treasury.OutboundTransfers.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.OutboundTransfers.Request.Cancel.self)
    }
}

extension StripeContracts9.Treasury.OutboundTransfers {
    public enum Request {}
}

extension StripeContracts9.Treasury.OutboundTransfers.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var financialAccount: String
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts9.Treasury.OutboundTransfers.Request.ListQuery.Status?

        public init(
            financialAccount: String,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts9.Treasury.OutboundTransfers.Request.ListQuery.Status? = nil
        ) {
            self.financialAccount = financialAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var financialAccount: String
        public var description: String?
        public var destinationPaymentMethod: String?
        public var destinationPaymentMethodData: StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodData?
        public var destinationPaymentMethodOptions: StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodOptions?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var statementDescriptor: String?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            financialAccount: String,
            description: String? = nil,
            destinationPaymentMethod: String? = nil,
            destinationPaymentMethodData: StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodData? = nil,
            destinationPaymentMethodOptions: StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodOptions? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            statementDescriptor: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.financialAccount = financialAccount
            self.description = description
            self.destinationPaymentMethod = destinationPaymentMethod
            self.destinationPaymentMethodData = destinationPaymentMethodData
            self.destinationPaymentMethodOptions = destinationPaymentMethodOptions
            self.expand = expand
            self.metadata = metadata
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers {
    public enum Reply {}
}

extension StripeContracts9.Treasury.OutboundTransfers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TreasuryOutboundTransfer]
        public var hasMore: Bool
        public let object: StripeContracts9.Treasury.OutboundTransfers.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TreasuryOutboundTransfer], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TreasuryOutboundTransfer], hasMore: Bool, object: StripeContracts9.Treasury.OutboundTransfers.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case failed
        case posted
        case processing
        case returned
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.OutboundTransfers.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodData {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case financialAccount = "financial_account"
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodOptions.UsBankAccount.Network {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodOptions.UsBankAccount {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
        case usDomesticWire = "us_domestic_wire"
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var network: StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodOptions.UsBankAccount.Network?

        public init(network: StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodOptions.UsBankAccount.Network? = nil) {
            self.network = network
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.Create {
    @Form(keys: .snake)
    public struct DestinationPaymentMethodData: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodData.TypeValue
        public var financialAccount: String?

        public init(financialAccount: String? = nil) {
            self.financialAccount = financialAccount
            self.type = .financialAccount
        }

        private init(type: StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodData.TypeValue, financialAccount: String?) {
            self.type = type
            self.financialAccount = financialAccount
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.Create {
    @Form(keys: .snake)
    public struct DestinationPaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var usBankAccount: Stripe.Change<StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodOptions.UsBankAccount>?

        public init(usBankAccount: Stripe.Change<StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodOptions.UsBankAccount>? = nil) {
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.OutboundTransfers.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
