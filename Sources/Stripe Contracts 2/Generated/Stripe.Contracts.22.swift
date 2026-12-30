public import Coder
public import Form
import Form_ISO_4217
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BalanceTransactions: BalanceTransactions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts2.BalanceTransactions.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.BalanceTransactions.Reply.List
            func get(id: String, _ query: StripeContracts2.BalanceTransactions.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.BalanceTransaction
        }
    }
}

extension StripeContracts2.BalanceTransactions: HTTP.Interface {}

extension StripeContracts2.BalanceTransactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/balance_transactions"
        HTTP.Query.form(StripeContracts2.BalanceTransactions.Request.ListQuery.self)
    }
}

extension StripeContracts2.BalanceTransactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/balance_transactions"
        \.id
        HTTP.Query.form(StripeContracts2.BalanceTransactions.Request.GetQuery.self)
    }
}

extension StripeContracts2.BalanceTransactions {
    public enum Request {}
}

extension StripeContracts2.BalanceTransactions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts2.BalanceTransactions.Request.ListQuery.Created?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var payout: String?
        public var source: String?
        public var startingAfter: String?
        public var type: String?

        public init(
            created: StripeContracts2.BalanceTransactions.Request.ListQuery.Created? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            payout: String? = nil,
            source: String? = nil,
            startingAfter: String? = nil,
            type: String? = nil
        ) {
            self.created = created
            self.currency = currency
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.payout = payout
            self.source = source
            self.startingAfter = startingAfter
            self.type = type
        }
    }
}

extension StripeContracts2.BalanceTransactions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.BalanceTransactions {
    public enum Reply {}
}

extension StripeContracts2.BalanceTransactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.BalanceTransaction]
        public var hasMore: Bool
        public let object: StripeContracts2.BalanceTransactions.Reply.List.Object
        public var url: String

        public init(data: [Stripe.BalanceTransaction], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.BalanceTransaction], hasMore: Bool, object: StripeContracts2.BalanceTransactions.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.BalanceTransactions.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts2.BalanceTransactions.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts2.BalanceTransactions.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts2.BalanceTransactions.Request.ListQuery.Created {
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

extension StripeContracts2.BalanceTransactions.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts2.BalanceTransactions.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts2.BalanceTransactions.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.BalanceTransactions.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
