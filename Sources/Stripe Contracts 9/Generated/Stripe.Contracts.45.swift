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
    public struct TransactionEntries: TransactionEntries.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts9.Treasury.TransactionEntries.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Treasury.TransactionEntries.Reply.List
            func get(id: String, _ query: StripeContracts9.Treasury.TransactionEntries.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TreasuryTransactionEntry
        }
    }
}

extension StripeContracts9.Treasury.TransactionEntries: HTTP.Interface {}

extension StripeContracts9.Treasury.TransactionEntries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/transaction_entries"
        HTTP.Query.form(StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.self)
    }
}

extension StripeContracts9.Treasury.TransactionEntries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/transaction_entries"
        \.id
        HTTP.Query.form(StripeContracts9.Treasury.TransactionEntries.Request.GetQuery.self)
    }
}

extension StripeContracts9.Treasury.TransactionEntries {
    public enum Request {}
}

extension StripeContracts9.Treasury.TransactionEntries.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var financialAccount: String
        public var created: StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.Created?
        public var effectiveAt: StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.EffectiveAt?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var orderBy: StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.OrderBy?
        public var startingAfter: String?
        public var transaction: String?

        public init(
            financialAccount: String,
            created: StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.Created? = nil,
            effectiveAt: StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.EffectiveAt? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            orderBy: StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.OrderBy? = nil,
            startingAfter: String? = nil,
            transaction: String? = nil
        ) {
            self.financialAccount = financialAccount
            self.created = created
            self.effectiveAt = effectiveAt
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.orderBy = orderBy
            self.startingAfter = startingAfter
            self.transaction = transaction
        }
    }
}

extension StripeContracts9.Treasury.TransactionEntries.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.TransactionEntries {
    public enum Reply {}
}

extension StripeContracts9.Treasury.TransactionEntries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TreasuryTransactionEntry]
        public var hasMore: Bool
        public let object: StripeContracts9.Treasury.TransactionEntries.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TreasuryTransactionEntry], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TreasuryTransactionEntry], hasMore: Bool, object: StripeContracts9.Treasury.TransactionEntries.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.Created {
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

extension StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.EffectiveAt {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.EffectiveAt.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.EffectiveAt.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.EffectiveAt {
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

extension StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.TransactionEntries.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts9.Treasury.TransactionEntries.Request.ListQuery {
    public indirect enum EffectiveAt: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.EffectiveAt.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts9.Treasury.TransactionEntries.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case effectiveAt = "effective_at"
    }
}

extension StripeContracts9.Treasury.TransactionEntries.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.TransactionEntries.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
