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
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_6

extension StripeContracts9.Treasury {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FinancialAccounts: FinancialAccounts.Interface, Sendable {
        public protocol Interface {
            var features: StripeContracts9.Treasury.FinancialAccounts.Features { get }
            func list(_ query: StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Treasury.FinancialAccounts.Reply.List
            func create(
                _ headers: StripeContracts9.Treasury.FinancialAccounts.Request.CreateHeaders,
                _ request: StripeContracts9.Treasury.FinancialAccounts.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccount
            func get(financialAccount: String, _ query: StripeContracts9.Treasury.FinancialAccounts.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccount
            func update(
                financialAccount: String,
                _ headers: StripeContracts9.Treasury.FinancialAccounts.Request.UpdateHeaders,
                _ request: StripeContracts9.Treasury.FinancialAccounts.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccount
            func close(
                financialAccount: String,
                _ headers: StripeContracts9.Treasury.FinancialAccounts.Request.CloseHeaders,
                _ request: StripeContracts9.Treasury.FinancialAccounts.Request.Close
            ) async throws(Stripe.Failure) -> Stripe.TreasuryFinancialAccount
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts: HTTP.Interface {}

extension StripeContracts9.Treasury.FinancialAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/financial_accounts"
        HTTP.Query.form(StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.self)
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/financial_accounts"
        HTTP.Header.record(StripeContracts9.Treasury.FinancialAccounts.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.FinancialAccounts.Request.Create.self)
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/financial_accounts"
        \.financialAccount
        HTTP.Query.form(StripeContracts9.Treasury.FinancialAccounts.Request.GetQuery.self)
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/financial_accounts"
        \.financialAccount
        HTTP.Header.record(StripeContracts9.Treasury.FinancialAccounts.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.FinancialAccounts.Request.Update.self)
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Close: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/financial_accounts"
        \.financialAccount
        "close"
        HTTP.Header.record(StripeContracts9.Treasury.FinancialAccounts.Request.CloseHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.FinancialAccounts.Request.Close.self)
    }
}

extension StripeContracts9.Treasury.FinancialAccounts {
    public enum Request {}
}

extension StripeContracts9.Treasury.FinancialAccounts.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Status?

        public init(
            created: StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Status? = nil
        ) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var supportedCurrencies: [String]
        public var expand: [String]?
        public var features: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features?
        public var metadata: [String: String]?
        public var nickname: Stripe.Change<String>?
        public var platformRestrictions: StripeContracts9.Treasury.FinancialAccounts.Request.Create.PlatformRestrictions?

        public init(
            supportedCurrencies: [String],
            expand: [String]? = nil,
            features: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features? = nil,
            metadata: [String: String]? = nil,
            nickname: Stripe.Change<String>? = nil,
            platformRestrictions: StripeContracts9.Treasury.FinancialAccounts.Request.Create.PlatformRestrictions? = nil
        ) {
            self.supportedCurrencies = supportedCurrencies
            self.expand = expand
            self.features = features
            self.metadata = metadata
            self.nickname = nickname
            self.platformRestrictions = platformRestrictions
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var features: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features?
        public var forwardingSettings: StripeContracts9.Treasury.FinancialAccounts.Request.Update.ForwardingSettings?
        public var metadata: [String: String]?
        public var nickname: Stripe.Change<String>?
        public var platformRestrictions: StripeContracts9.Treasury.FinancialAccounts.Request.Update.PlatformRestrictions?

        public init(
            expand: [String]? = nil,
            features: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features? = nil,
            forwardingSettings: StripeContracts9.Treasury.FinancialAccounts.Request.Update.ForwardingSettings? = nil,
            metadata: [String: String]? = nil,
            nickname: Stripe.Change<String>? = nil,
            platformRestrictions: StripeContracts9.Treasury.FinancialAccounts.Request.Update.PlatformRestrictions? = nil
        ) {
            self.expand = expand
            self.features = features
            self.forwardingSettings = forwardingSettings
            self.metadata = metadata
            self.nickname = nickname
            self.platformRestrictions = platformRestrictions
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request {
    public struct CloseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request {
    @Form(keys: .snake)
    public struct Close: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var forwardingSettings: StripeContracts9.Treasury.FinancialAccounts.Request.Close.ForwardingSettings?

        public init(expand: [String]? = nil, forwardingSettings: StripeContracts9.Treasury.FinancialAccounts.Request.Close.ForwardingSettings? = nil) {
            self.expand = expand
            self.forwardingSettings = forwardingSettings
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts {
    public enum Reply {}
}

extension StripeContracts9.Treasury.FinancialAccounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TreasuryFinancialAccount]
        public var hasMore: Bool
        public let object: StripeContracts9.Treasury.FinancialAccounts.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TreasuryFinancialAccount], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TreasuryFinancialAccount], hasMore: Bool, object: StripeContracts9.Treasury.FinancialAccounts.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case closed
        case open
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.FinancialAccounts.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.FinancialAddresses {
    @Form(keys: .snake)
    public struct Aba: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.InboundTransfers {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundPayments {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundPayments {
    @Form(keys: .snake)
    public struct UsDomesticWire: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundTransfers {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundTransfers {
    @Form(keys: .snake)
    public struct UsDomesticWire: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features {
    @Form(keys: .snake)
    public struct CardIssuing: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features {
    @Form(keys: .snake)
    public struct DepositInsurance: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features {
    @Form(keys: .snake)
    public struct FinancialAddresses: Hashable, Sendable, Form.Coded {
        public var aba: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.FinancialAddresses.Aba?

        public init(aba: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.FinancialAddresses.Aba? = nil) {
            self.aba = aba
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features {
    @Form(keys: .snake)
    public struct InboundTransfers: Hashable, Sendable, Form.Coded {
        public var ach: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.InboundTransfers.Ach?

        public init(ach: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.InboundTransfers.Ach? = nil) {
            self.ach = ach
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features {
    @Form(keys: .snake)
    public struct IntraStripeFlows: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features {
    @Form(keys: .snake)
    public struct OutboundPayments: Hashable, Sendable, Form.Coded {
        public var ach: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundPayments.Ach?
        public var usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundPayments.UsDomesticWire?

        public init(
            ach: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundPayments.Ach? = nil,
            usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundPayments.UsDomesticWire? = nil
        ) {
            self.ach = ach
            self.usDomesticWire = usDomesticWire
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features {
    @Form(keys: .snake)
    public struct OutboundTransfers: Hashable, Sendable, Form.Coded {
        public var ach: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundTransfers.Ach?
        public var usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundTransfers.UsDomesticWire?

        public init(
            ach: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundTransfers.Ach? = nil,
            usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundTransfers.UsDomesticWire? = nil
        ) {
            self.ach = ach
            self.usDomesticWire = usDomesticWire
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.PlatformRestrictions.InboundFlows {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.PlatformRestrictions.OutboundFlows {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.PlatformRestrictions {
    public enum InboundFlows: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case restricted
        case unrestricted
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create.PlatformRestrictions {
    public enum OutboundFlows: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case restricted
        case unrestricted
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var cardIssuing: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.CardIssuing?
        public var depositInsurance: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.DepositInsurance?
        public var financialAddresses: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.FinancialAddresses?
        public var inboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.InboundTransfers?
        public var intraStripeFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.IntraStripeFlows?
        public var outboundPayments: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundPayments?
        public var outboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundTransfers?

        public init(
            cardIssuing: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.CardIssuing? = nil,
            depositInsurance: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.DepositInsurance? = nil,
            financialAddresses: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.FinancialAddresses? = nil,
            inboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.InboundTransfers? = nil,
            intraStripeFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.IntraStripeFlows? = nil,
            outboundPayments: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundPayments? = nil,
            outboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Request.Create.Features.OutboundTransfers? = nil
        ) {
            self.cardIssuing = cardIssuing
            self.depositInsurance = depositInsurance
            self.financialAddresses = financialAddresses
            self.inboundTransfers = inboundTransfers
            self.intraStripeFlows = intraStripeFlows
            self.outboundPayments = outboundPayments
            self.outboundTransfers = outboundTransfers
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Create {
    @Form(keys: .snake)
    public struct PlatformRestrictions: Hashable, Sendable, Form.Coded {
        public var inboundFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Create.PlatformRestrictions.InboundFlows?
        public var outboundFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Create.PlatformRestrictions.OutboundFlows?

        public init(
            inboundFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Create.PlatformRestrictions.InboundFlows? = nil,
            outboundFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Create.PlatformRestrictions.OutboundFlows? = nil
        ) {
            self.inboundFlows = inboundFlows
            self.outboundFlows = outboundFlows
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.FinancialAddresses {
    @Form(keys: .snake)
    public struct Aba: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.InboundTransfers {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundPayments {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundPayments {
    @Form(keys: .snake)
    public struct UsDomesticWire: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundTransfers {
    @Form(keys: .snake)
    public struct Ach: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundTransfers {
    @Form(keys: .snake)
    public struct UsDomesticWire: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features {
    @Form(keys: .snake)
    public struct CardIssuing: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features {
    @Form(keys: .snake)
    public struct DepositInsurance: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features {
    @Form(keys: .snake)
    public struct FinancialAddresses: Hashable, Sendable, Form.Coded {
        public var aba: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.FinancialAddresses.Aba?

        public init(aba: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.FinancialAddresses.Aba? = nil) {
            self.aba = aba
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features {
    @Form(keys: .snake)
    public struct InboundTransfers: Hashable, Sendable, Form.Coded {
        public var ach: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.InboundTransfers.Ach?

        public init(ach: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.InboundTransfers.Ach? = nil) {
            self.ach = ach
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features {
    @Form(keys: .snake)
    public struct IntraStripeFlows: Hashable, Sendable, Form.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features {
    @Form(keys: .snake)
    public struct OutboundPayments: Hashable, Sendable, Form.Coded {
        public var ach: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundPayments.Ach?
        public var usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundPayments.UsDomesticWire?

        public init(
            ach: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundPayments.Ach? = nil,
            usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundPayments.UsDomesticWire? = nil
        ) {
            self.ach = ach
            self.usDomesticWire = usDomesticWire
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features {
    @Form(keys: .snake)
    public struct OutboundTransfers: Hashable, Sendable, Form.Coded {
        public var ach: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundTransfers.Ach?
        public var usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundTransfers.UsDomesticWire?

        public init(
            ach: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundTransfers.Ach? = nil,
            usDomesticWire: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundTransfers.UsDomesticWire? = nil
        ) {
            self.ach = ach
            self.usDomesticWire = usDomesticWire
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.ForwardingSettings.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.ForwardingSettings {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case financialAccount = "financial_account"
        case paymentMethod = "payment_method"
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.PlatformRestrictions.InboundFlows {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.PlatformRestrictions.OutboundFlows {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.PlatformRestrictions {
    public enum InboundFlows: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case restricted
        case unrestricted
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update.PlatformRestrictions {
    public enum OutboundFlows: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case restricted
        case unrestricted
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var cardIssuing: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.CardIssuing?
        public var depositInsurance: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.DepositInsurance?
        public var financialAddresses: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.FinancialAddresses?
        public var inboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.InboundTransfers?
        public var intraStripeFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.IntraStripeFlows?
        public var outboundPayments: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundPayments?
        public var outboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundTransfers?

        public init(
            cardIssuing: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.CardIssuing? = nil,
            depositInsurance: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.DepositInsurance? = nil,
            financialAddresses: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.FinancialAddresses? = nil,
            inboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.InboundTransfers? = nil,
            intraStripeFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.IntraStripeFlows? = nil,
            outboundPayments: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundPayments? = nil,
            outboundTransfers: StripeContracts9.Treasury.FinancialAccounts.Request.Update.Features.OutboundTransfers? = nil
        ) {
            self.cardIssuing = cardIssuing
            self.depositInsurance = depositInsurance
            self.financialAddresses = financialAddresses
            self.inboundTransfers = inboundTransfers
            self.intraStripeFlows = intraStripeFlows
            self.outboundPayments = outboundPayments
            self.outboundTransfers = outboundTransfers
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update {
    @Form(keys: .snake)
    public struct ForwardingSettings: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.Treasury.FinancialAccounts.Request.Update.ForwardingSettings.TypeValue
        public var financialAccount: String?
        public var paymentMethod: String?

        public init(type: StripeContracts9.Treasury.FinancialAccounts.Request.Update.ForwardingSettings.TypeValue, financialAccount: String? = nil, paymentMethod: String? = nil) {
            self.type = type
            self.financialAccount = financialAccount
            self.paymentMethod = paymentMethod
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Update {
    @Form(keys: .snake)
    public struct PlatformRestrictions: Hashable, Sendable, Form.Coded {
        public var inboundFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Update.PlatformRestrictions.InboundFlows?
        public var outboundFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Update.PlatformRestrictions.OutboundFlows?

        public init(
            inboundFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Update.PlatformRestrictions.InboundFlows? = nil,
            outboundFlows: StripeContracts9.Treasury.FinancialAccounts.Request.Update.PlatformRestrictions.OutboundFlows? = nil
        ) {
            self.inboundFlows = inboundFlows
            self.outboundFlows = outboundFlows
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.CloseHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.CloseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Close.ForwardingSettings.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Close.ForwardingSettings {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case financialAccount = "financial_account"
        case paymentMethod = "payment_method"
    }
}

extension StripeContracts9.Treasury.FinancialAccounts.Request.Close {
    @Form(keys: .snake)
    public struct ForwardingSettings: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.Treasury.FinancialAccounts.Request.Close.ForwardingSettings.TypeValue
        public var financialAccount: String?
        public var paymentMethod: String?

        public init(type: StripeContracts9.Treasury.FinancialAccounts.Request.Close.ForwardingSettings.TypeValue, financialAccount: String? = nil, paymentMethod: String? = nil) {
            self.type = type
            self.financialAccount = financialAccount
            self.paymentMethod = paymentMethod
        }
    }
}
