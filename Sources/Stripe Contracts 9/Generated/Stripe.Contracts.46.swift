public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types

extension StripeContracts9.Treasury {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts9.Treasury.Transactions.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Treasury.Transactions.Reply.List
            func get(id: String, _ query: StripeContracts9.Treasury.Transactions.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TreasuryTransaction
        }
    }
}

extension StripeContracts9.Treasury.Transactions: HTTP.Interface {}

extension StripeContracts9.Treasury.Transactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/transactions"
        HTTP.Query.form(StripeContracts9.Treasury.Transactions.Request.ListQuery.self)
    }
}

extension StripeContracts9.Treasury.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/transactions"
        \.id
        HTTP.Query.form(StripeContracts9.Treasury.Transactions.Request.GetQuery.self)
    }
}

extension StripeContracts9.Treasury.Transactions {
    public enum Request {}
}

extension StripeContracts9.Treasury.Transactions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var financialAccount: String
        public var created: StripeContracts9.Treasury.Transactions.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var orderBy: StripeContracts9.Treasury.Transactions.Request.ListQuery.OrderBy?
        public var startingAfter: String?
        public var status: StripeContracts9.Treasury.Transactions.Request.ListQuery.Status?
        public var statusTransitions: StripeContracts9.Treasury.Transactions.Request.ListQuery.StatusTransitions?

        public init(
            financialAccount: String,
            created: StripeContracts9.Treasury.Transactions.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            orderBy: StripeContracts9.Treasury.Transactions.Request.ListQuery.OrderBy? = nil,
            startingAfter: String? = nil,
            status: StripeContracts9.Treasury.Transactions.Request.ListQuery.Status? = nil,
            statusTransitions: StripeContracts9.Treasury.Transactions.Request.ListQuery.StatusTransitions? = nil
        ) {
            self.financialAccount = financialAccount
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.orderBy = orderBy
            self.startingAfter = startingAfter
            self.status = status
            self.statusTransitions = statusTransitions
        }
    }
}

extension StripeContracts9.Treasury.Transactions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.Transactions {
    public enum Reply {}
}

extension StripeContracts9.Treasury.Transactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TreasuryTransaction]
        public var hasMore: Bool
        public let object: StripeContracts9.Treasury.Transactions.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TreasuryTransaction], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TreasuryTransaction], hasMore: Bool, object: StripeContracts9.Treasury.Transactions.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Treasury.Transactions.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.Treasury.Transactions.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts9.Treasury.Transactions.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.Treasury.Transactions.Request.ListQuery.Created {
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

extension StripeContracts9.Treasury.Transactions.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.Transactions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.Transactions.Request.ListQuery.StatusTransitions.PostedAt {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.Treasury.Transactions.Request.ListQuery.StatusTransitions.PostedAt.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts9.Treasury.Transactions.Request.ListQuery.StatusTransitions.PostedAt.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.Treasury.Transactions.Request.ListQuery.StatusTransitions.PostedAt {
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

extension StripeContracts9.Treasury.Transactions.Request.ListQuery.StatusTransitions {
    public indirect enum PostedAt: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts9.Treasury.Transactions.Request.ListQuery.StatusTransitions.PostedAt.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts9.Treasury.Transactions.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts9.Treasury.Transactions.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts9.Treasury.Transactions.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case postedAt = "posted_at"
    }
}

extension StripeContracts9.Treasury.Transactions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case posted
        case void
    }
}

extension StripeContracts9.Treasury.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct StatusTransitions: Hashable, Sendable, Form.Coded {
        public var postedAt: StripeContracts9.Treasury.Transactions.Request.ListQuery.StatusTransitions.PostedAt?

        public init(postedAt: StripeContracts9.Treasury.Transactions.Request.ListQuery.StatusTransitions.PostedAt? = nil) {
            self.postedAt = postedAt
        }
    }
}

extension StripeContracts9.Treasury.Transactions.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.Transactions.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
