public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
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
import JSON_Decimal
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_6

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plans: Plans.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts6.Plans.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.Plans.Reply.List
            func create(_ headers: StripeContracts6.Plans.Request.CreateHeaders, _ request: StripeContracts6.Plans.Request.Create) async throws(Stripe.Failure) -> Stripe.Plan
            func get(plan: String, _ query: StripeContracts6.Plans.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Plan
            func update(plan: String, _ headers: StripeContracts6.Plans.Request.UpdateHeaders, _ request: StripeContracts6.Plans.Request.Update) async throws(Stripe.Failure) -> Stripe.Plan
            func delete(plan: String) async throws(Stripe.Failure) -> Stripe.DeletedPlan
        }
    }
}

extension StripeContracts6.Plans: HTTP.Interface {}

extension StripeContracts6.Plans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/plans"
        HTTP.Query.form(StripeContracts6.Plans.Request.ListQuery.self)
    }
}

extension StripeContracts6.Plans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/plans"
        HTTP.Header.record(StripeContracts6.Plans.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.Plans.Request.Create.self)
    }
}

extension StripeContracts6.Plans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/plans"
        \.plan
        HTTP.Query.form(StripeContracts6.Plans.Request.GetQuery.self)
    }
}

extension StripeContracts6.Plans.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/plans"
        \.plan
        HTTP.Header.record(StripeContracts6.Plans.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.Plans.Request.Update.self)
    }
}

extension StripeContracts6.Plans.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/plans"
        \.plan
    }
}

extension StripeContracts6.Plans {
    public enum Request {}
}

extension StripeContracts6.Plans.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var created: StripeContracts6.Plans.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var product: String?
        public var startingAfter: String?

        public init(
            active: Bool? = nil,
            created: StripeContracts6.Plans.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            product: String? = nil,
            startingAfter: String? = nil
        ) {
            self.active = active
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.product = product
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts6.Plans.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Plans.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var interval: StripeContracts6.Plans.Request.Create.Interval
        public var active: Bool?
        public var amount: Int64?
        public var amountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var billingScheme: StripeContracts6.Plans.Request.Create.BillingScheme?
        public var expand: [String]?
        public var id: String?
        public var intervalCount: Int64?
        public var metadata: Stripe.Change<[String: String]>?
        public var meter: String?
        public var nickname: String?
        public var product: StripeContracts6.Plans.Request.Create.Product?
        public var tiers: [StripeContracts6.Plans.Request.Create.Tiers]?
        public var tiersMode: StripeContracts6.Plans.Request.Create.TiersMode?
        public var transformUsage: StripeContracts6.Plans.Request.Create.TransformUsage?
        public var trialPeriodDays: Int64?
        public var usageType: StripeContracts6.Plans.Request.Create.UsageType?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            interval: StripeContracts6.Plans.Request.Create.Interval,
            active: Bool? = nil,
            amount: Int64? = nil,
            amountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            billingScheme: StripeContracts6.Plans.Request.Create.BillingScheme? = nil,
            expand: [String]? = nil,
            id: String? = nil,
            intervalCount: Int64? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            meter: String? = nil,
            nickname: String? = nil,
            product: StripeContracts6.Plans.Request.Create.Product? = nil,
            tiers: [StripeContracts6.Plans.Request.Create.Tiers]? = nil,
            tiersMode: StripeContracts6.Plans.Request.Create.TiersMode? = nil,
            transformUsage: StripeContracts6.Plans.Request.Create.TransformUsage? = nil,
            trialPeriodDays: Int64? = nil,
            usageType: StripeContracts6.Plans.Request.Create.UsageType? = nil
        ) {
            self.currency = currency
            self.interval = interval
            self.active = active
            self.amount = amount
            self.amountDecimal = amountDecimal
            self.billingScheme = billingScheme
            self.expand = expand
            self.id = id
            self.intervalCount = intervalCount
            self.metadata = metadata
            self.meter = meter
            self.nickname = nickname
            self.product = product
            self.tiers = tiers
            self.tiersMode = tiersMode
            self.transformUsage = transformUsage
            self.trialPeriodDays = trialPeriodDays
            self.usageType = usageType
        }
    }
}

extension StripeContracts6.Plans.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.Plans.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Plans.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var nickname: String?
        public var product: String?
        public var trialPeriodDays: Int64?

        public init(active: Bool? = nil, expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, nickname: String? = nil, product: String? = nil, trialPeriodDays: Int64? = nil) {
            self.active = active
            self.expand = expand
            self.metadata = metadata
            self.nickname = nickname
            self.product = product
            self.trialPeriodDays = trialPeriodDays
        }
    }
}

extension StripeContracts6.Plans {
    public enum Reply {}
}

extension StripeContracts6.Plans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Plan]
        public var hasMore: Bool
        public let object: StripeContracts6.Plans.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Plan], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Plan], hasMore: Bool, object: StripeContracts6.Plans.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.Plans.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts6.Plans.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts6.Plans.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts6.Plans.Request.ListQuery.Created {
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

extension StripeContracts6.Plans.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts6.Plans.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts6.Plans.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.Plans.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.Plans.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Plans.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Plans.Request.Create.BillingScheme {
    public var description: String { rawValue }
}

extension StripeContracts6.Plans.Request.Create.Interval {
    public var description: String { rawValue }
}

extension StripeContracts6.Plans.Request.Create.Product.InlineProductParams {
    @Form(keys: .snake)
    public struct TaxDetails: Hashable, Sendable, Form.Coded {
        public var performanceLocation: String?
        public var taxCode: Stripe.Change<String>?

        public init(performanceLocation: String? = nil, taxCode: Stripe.Change<String>? = nil) {
            self.performanceLocation = performanceLocation
            self.taxCode = taxCode
        }
    }
}

extension StripeContracts6.Plans.Request.Create.Product {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts6.Plans.Request.Create.Product.InlineProductParams.fields, node) { return .inlineProductParams(value) }
                if let value = Stripe.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .inlineProductParams(let value): try StripeContracts6.Plans.Request.Create.Product.InlineProductParams.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts6.Plans.Request.Create.Product {
    @Form(keys: .snake)
    public struct InlineProductParams: Hashable, Sendable, Form.Coded {
        public var name: String
        public var active: Bool?
        public var id: String?
        public var metadata: [String: String]?
        public var statementDescriptor: String?
        public var taxCode: String?
        public var taxDetails: StripeContracts6.Plans.Request.Create.Product.InlineProductParams.TaxDetails?
        public var unitLabel: String?

        public init(
            name: String,
            active: Bool? = nil,
            id: String? = nil,
            metadata: [String: String]? = nil,
            statementDescriptor: String? = nil,
            taxCode: String? = nil,
            taxDetails: StripeContracts6.Plans.Request.Create.Product.InlineProductParams.TaxDetails? = nil,
            unitLabel: String? = nil
        ) {
            self.name = name
            self.active = active
            self.id = id
            self.metadata = metadata
            self.statementDescriptor = statementDescriptor
            self.taxCode = taxCode
            self.taxDetails = taxDetails
            self.unitLabel = unitLabel
        }
    }
}

extension StripeContracts6.Plans.Request.Create.Tiers.UpTo {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .inf(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .inf(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts6.Plans.Request.Create.Tiers {
    public indirect enum UpTo: Hashable, Sendable, Form.Coded {
        case inf(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts6.Plans.Request.Create.TiersMode {
    public var description: String { rawValue }
}

extension StripeContracts6.Plans.Request.Create.TransformUsage.Round {
    public var description: String { rawValue }
}

extension StripeContracts6.Plans.Request.Create.TransformUsage {
    public enum Round: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case down
        case up
    }
}

extension StripeContracts6.Plans.Request.Create.UsageType {
    public var description: String { rawValue }
}

extension StripeContracts6.Plans.Request.Create {
    public enum BillingScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case tiered
    }
}

extension StripeContracts6.Plans.Request.Create {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts6.Plans.Request.Create {
    public indirect enum Product: Hashable, Sendable, Form.Coded {
        case inlineProductParams(StripeContracts6.Plans.Request.Create.Product.InlineProductParams)
        case text(String)
    }
}

extension StripeContracts6.Plans.Request.Create {
    @Form(keys: .snake)
    public struct Tiers: Hashable, Sendable, Form.Coded {
        public var upTo: StripeContracts6.Plans.Request.Create.Tiers.UpTo
        public var flatAmount: Int64?
        public var flatAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            upTo: StripeContracts6.Plans.Request.Create.Tiers.UpTo,
            flatAmount: Int64? = nil,
            flatAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.upTo = upTo
            self.flatAmount = flatAmount
            self.flatAmountDecimal = flatAmountDecimal
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts6.Plans.Request.Create {
    public enum TiersMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case graduated
        case volume
    }
}

extension StripeContracts6.Plans.Request.Create {
    @Form(keys: .snake)
    public struct TransformUsage: Hashable, Sendable, Form.Coded {
        public var divideBy: Int64
        public var round: StripeContracts6.Plans.Request.Create.TransformUsage.Round

        public init(divideBy: Int64, round: StripeContracts6.Plans.Request.Create.TransformUsage.Round) {
            self.divideBy = divideBy
            self.round = round
        }
    }
}

extension StripeContracts6.Plans.Request.Create {
    public enum UsageType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case licensed
        case metered
    }
}

extension StripeContracts6.Plans.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Plans.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
