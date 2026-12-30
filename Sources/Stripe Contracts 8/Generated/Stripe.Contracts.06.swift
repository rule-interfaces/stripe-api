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

extension StripeContracts8.Tax {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registrations: Registrations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts8.Tax.Registrations.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts8.Tax.Registrations.Reply.List
            func create(
                _ headers: StripeContracts8.Tax.Registrations.Request.CreateHeaders,
                _ request: StripeContracts8.Tax.Registrations.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TaxRegistration
            func get(id: String, _ query: StripeContracts8.Tax.Registrations.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TaxRegistration
            func update(
                id: String,
                _ headers: StripeContracts8.Tax.Registrations.Request.UpdateHeaders,
                _ request: StripeContracts8.Tax.Registrations.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.TaxRegistration
        }
    }
}

extension StripeContracts8.Tax.Registrations: HTTP.Interface {}

extension StripeContracts8.Tax.Registrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax/registrations"
        HTTP.Query.form(StripeContracts8.Tax.Registrations.Request.ListQuery.self)
    }
}

extension StripeContracts8.Tax.Registrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tax/registrations"
        HTTP.Header.record(StripeContracts8.Tax.Registrations.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Tax.Registrations.Request.Create.self)
    }
}

extension StripeContracts8.Tax.Registrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax/registrations"
        \.id
        HTTP.Query.form(StripeContracts8.Tax.Registrations.Request.GetQuery.self)
    }
}

extension StripeContracts8.Tax.Registrations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tax/registrations"
        \.id
        HTTP.Header.record(StripeContracts8.Tax.Registrations.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts8.Tax.Registrations.Request.Update.self)
    }
}

extension StripeContracts8.Tax.Registrations {
    public enum Request {}
}

extension StripeContracts8.Tax.Registrations.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts8.Tax.Registrations.Request.ListQuery.Status?

        public init(
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts8.Tax.Registrations.Request.ListQuery.Status? = nil
        ) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var activeFrom: StripeContracts8.Tax.Registrations.Request.Create.ActiveFrom
        public var country: String
        public var countryOptions: Stripe.Looped<StripeContracts8.Tax.Registrations.Request.Create.CountryOptions>
        public var expand: [String]?
        public var expiresAt: Int64?

        public init(
            activeFrom: StripeContracts8.Tax.Registrations.Request.Create.ActiveFrom,
            country: String,
            countryOptions: Stripe.Looped<StripeContracts8.Tax.Registrations.Request.Create.CountryOptions>,
            expand: [String]? = nil,
            expiresAt: Int64? = nil
        ) {
            self.activeFrom = activeFrom
            self.country = country
            self.countryOptions = countryOptions
            self.expand = expand
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var activeFrom: StripeContracts8.Tax.Registrations.Request.Update.ActiveFrom?
        public var expand: [String]?
        public var expiresAt: Stripe.Change<StripeContracts8.Tax.Registrations.Request.Update.ExpiresAt>?

        public init(
            activeFrom: StripeContracts8.Tax.Registrations.Request.Update.ActiveFrom? = nil,
            expand: [String]? = nil,
            expiresAt: Stripe.Change<StripeContracts8.Tax.Registrations.Request.Update.ExpiresAt>? = nil
        ) {
            self.activeFrom = activeFrom
            self.expand = expand
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts8.Tax.Registrations {
    public enum Reply {}
}

extension StripeContracts8.Tax.Registrations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TaxRegistration]
        public var hasMore: Bool
        public let object: StripeContracts8.Tax.Registrations.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TaxRegistration], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TaxRegistration], hasMore: Bool, object: StripeContracts8.Tax.Registrations.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case all
        case expired
        case scheduled
    }
}

extension StripeContracts8.Tax.Registrations.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts8.Tax.Registrations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Tax.Registrations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.ActiveFrom {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Am.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Am {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Az.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Az {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bj.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bj {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bw.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bw {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.By.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.By {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ca.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ca {
    @Form(keys: .snake)
    public struct ProvinceStandard: Hashable, Sendable, Form.Coded {
        public var province: String

        public init(province: String) {
            self.province = province
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ca {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case provinceStandard = "province_standard"
        case simplified
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ci.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ci {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cl.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cl {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cm.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cm {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Co.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Co {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cr.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cr {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cv.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cv {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ec.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ec {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Eg.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Eg {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Igic.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Igic {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es {
    @Form(keys: .snake)
    public struct Igic: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Igic.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Igic.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case igic
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ge.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ge {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gh.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gh {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Id.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Id {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.In.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.In {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ke.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ke {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kg.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kg {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kh.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kh {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kr.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kr {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kz.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kz {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.La.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.La {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lk.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lk {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ma.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ma {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Md.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Md {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mu.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mu {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mx.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mx {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.My.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.My {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ng.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ng {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Np.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Np {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pe.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pe {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ph.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ph {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ru.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ru {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sa.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sa {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case smallSeller = "small_seller"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk.Standard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk.Standard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ioss
        case ossNonUnion = "oss_non_union"
        case ossUnion = "oss_union"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sn.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sn {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Th.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Th {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tj.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tj {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tr.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tr {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tw.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tw {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tz.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tz {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ua.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ua {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ug.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ug {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.StateSalesTax.Elections.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.StateSalesTax.Elections {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case localUseTax = "local_use_tax"
        case simplifiedSellersUseTax = "simplified_sellers_use_tax"
        case singleLocalUseTax = "single_local_use_tax"
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.StateSalesTax {
    @Form(keys: .snake)
    public struct Elections: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.StateSalesTax.Elections.TypeValue
        public var jurisdiction: String?

        public init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.StateSalesTax.Elections.TypeValue, jurisdiction: String? = nil) {
            self.type = type
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct AdmissionsTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct AttendanceTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct EntertainmentTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct GrossReceiptsTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct HospitalityTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct LocalAmusementTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct LocalLeaseTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct LuxuryTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct MassTransitParkingTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct ParkingTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct ResortTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct StateSalesTax: Hashable, Sendable, Form.Coded {
        public var elections: [StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.StateSalesTax.Elections]

        public init(elections: [StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.StateSalesTax.Elections]) {
            self.elections = elections
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct TourismTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case admissionsTax = "admissions_tax"
        case attendanceTax = "attendance_tax"
        case digitalExciseTax = "digital_excise_tax"
        case entertainmentTax = "entertainment_tax"
        case grossReceiptsTax = "gross_receipts_tax"
        case hospitalityTax = "hospitality_tax"
        case localAmusementTax = "local_amusement_tax"
        case localLeaseTax = "local_lease_tax"
        case luxuryTax = "luxury_tax"
        case massTransitParkingTax = "mass_transit_parking_tax"
        case parkingTax = "parking_tax"
        case resortTax = "resort_tax"
        case stateCommunicationsTax = "state_communications_tax"
        case stateRetailDeliveryFee = "state_retail_delivery_fee"
        case stateSalesTax = "state_sales_tax"
        case tourismTax = "tourism_tax"
        case utilityUsersTax = "utility_users_tax"
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us {
    @Form(keys: .snake)
    public struct UtilityUsersTax: Hashable, Sendable, Form.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uz.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uz {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Vn.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Vn {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zm.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zm {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case simplified
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw.Standard.PlaceOfSupplyScheme {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw.Standard {
    public enum PlaceOfSupplyScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inboundGoods = "inbound_goods"
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw {
    @Form(keys: .snake)
    public struct Standard: Hashable, Sendable, Form.Coded {
        public var placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw.Standard.PlaceOfSupplyScheme?

        public init(placeOfSupplyScheme: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw.Standard.PlaceOfSupplyScheme? = nil) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ae: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Al: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Am: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Am.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Am.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ao: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct At: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Au: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Aw: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Az: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Az.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Az.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ba: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Bb: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Bd: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Be: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Bf: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Bg: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Bh: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Bj: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bj.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bj.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Bs: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Bw: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bw.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bw.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct By: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.By.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.By.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ca: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ca.TypeValue
        public var provinceStandard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ca.ProvinceStandard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ca.TypeValue,
            provinceStandard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ca.ProvinceStandard? = nil
        ) {
            self.type = type
            self.provinceStandard = provinceStandard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Cd: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ch: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ci: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ci.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ci.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Cl: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cl.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cl.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Cm: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cm.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cm.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Co: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Co.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Co.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Cr: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cr.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cr.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Cv: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cv.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cv.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Cy: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Cz: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct De: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Dk: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ec: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ec.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ec.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ee: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Eg: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Eg.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Eg.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Es: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.TypeValue
        public var igic: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Igic?
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.TypeValue,
            igic: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Igic? = nil,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es.Standard? = nil
        ) {
            self.type = type
            self.igic = igic
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Et: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Fi: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Fr: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Gb: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ge: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ge.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ge.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Gh: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gh.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gh.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Gn: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Gr: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Hr: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Hu: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Id: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Id.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Id.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ie: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct In: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.In.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.In.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Is: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct It: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Jp: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ke: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ke.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ke.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Kg: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kg.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kg.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Kh: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kh.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kh.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Kr: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kr.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kr.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Kz: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kz.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kz.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct La: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.La.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.La.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Lk: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lk.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lk.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Lt: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Lu: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Lv: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ma: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ma.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ma.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Md: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Md.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Md.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Me: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Mk: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Mr: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Mt: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Mu: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mu.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mu.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Mx: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mx.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mx.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct My: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.My.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.My.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ng: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ng.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ng.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Nl: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct No: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Np: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Np.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Np.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Nz: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Om: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Pe: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pe.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pe.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ph: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ph.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ph.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Pl: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Pt: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ro: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Rs: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ru: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ru.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ru.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Sa: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sa.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sa.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Se: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Sg: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Si: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Sk: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk.Standard?

        public init(
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk.TypeValue,
            standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk.Standard? = nil
        ) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Sn: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sn.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sn.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Sr: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Th: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Th.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Th.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Tj: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tj.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tj.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Tr: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tr.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tr.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Tw: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tw.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tw.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Tz: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tz.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tz.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ua: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ua.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ua.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Ug: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ug.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ug.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Us: Hashable, Sendable, Form.Coded {
        public var state: String
        public var type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.TypeValue
        public var admissionsTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.AdmissionsTax?
        public var attendanceTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.AttendanceTax?
        public var entertainmentTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.EntertainmentTax?
        public var grossReceiptsTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.GrossReceiptsTax?
        public var hospitalityTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.HospitalityTax?
        public var localAmusementTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.LocalAmusementTax?
        public var localLeaseTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.LocalLeaseTax?
        public var luxuryTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.LuxuryTax?
        public var massTransitParkingTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.MassTransitParkingTax?
        public var parkingTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.ParkingTax?
        public var resortTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.ResortTax?
        public var stateSalesTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.StateSalesTax?
        public var tourismTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.TourismTax?
        public var utilityUsersTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.UtilityUsersTax?

        public init(
            state: String,
            type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.TypeValue,
            admissionsTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.AdmissionsTax? = nil,
            attendanceTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.AttendanceTax? = nil,
            entertainmentTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.EntertainmentTax? = nil,
            grossReceiptsTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.GrossReceiptsTax? = nil,
            hospitalityTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.HospitalityTax? = nil,
            localAmusementTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.LocalAmusementTax? = nil,
            localLeaseTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.LocalLeaseTax? = nil,
            luxuryTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.LuxuryTax? = nil,
            massTransitParkingTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.MassTransitParkingTax? = nil,
            parkingTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.ParkingTax? = nil,
            resortTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.ResortTax? = nil,
            stateSalesTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.StateSalesTax? = nil,
            tourismTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.TourismTax? = nil,
            utilityUsersTax: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us.UtilityUsersTax? = nil
        ) {
            self.state = state
            self.type = type
            self.admissionsTax = admissionsTax
            self.attendanceTax = attendanceTax
            self.entertainmentTax = entertainmentTax
            self.grossReceiptsTax = grossReceiptsTax
            self.hospitalityTax = hospitalityTax
            self.localAmusementTax = localAmusementTax
            self.localLeaseTax = localLeaseTax
            self.luxuryTax = luxuryTax
            self.massTransitParkingTax = massTransitParkingTax
            self.parkingTax = parkingTax
            self.resortTax = resortTax
            self.stateSalesTax = stateSalesTax
            self.tourismTax = tourismTax
            self.utilityUsersTax = utilityUsersTax
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Uy: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Uz: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uz.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uz.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Vn: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Vn.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Vn.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Za: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Zm: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zm.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zm.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create.CountryOptions {
    @Form(keys: .snake)
    public struct Zw: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw.TypeValue
        public var standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw.Standard?

        public init(standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw.Standard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw.TypeValue, standard: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw.Standard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create {
    public indirect enum ActiveFrom: Hashable, Sendable, Form.Coded {
        case now(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts8.Tax.Registrations.Request.Create {
    @Form(keys: .snake)
    public struct CountryOptions: Hashable, Sendable, Form.Coded {
        public var ae: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae?
        public var al: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al?
        public var am: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Am?
        public var ao: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao?
        public var at: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At?
        public var au: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au?
        public var aw: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw?
        public var az: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Az?
        public var ba: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba?
        public var bb: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb?
        public var bd: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd?
        public var be: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be?
        public var bf: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf?
        public var bg: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg?
        public var bh: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh?
        public var bj: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bj?
        public var bs: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs?
        public var bw: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bw?
        public var by: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.By?
        public var ca: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ca?
        public var cd: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd?
        public var ch: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch?
        public var ci: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ci?
        public var cl: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cl?
        public var cm: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cm?
        public var co: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Co?
        public var cr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cr?
        public var cv: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cv?
        public var cy: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy?
        public var cz: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz?
        public var de: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De?
        public var dk: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk?
        public var ec: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ec?
        public var ee: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee?
        public var eg: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Eg?
        public var es: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es?
        public var et: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et?
        public var fi: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi?
        public var fr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr?
        public var gb: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb?
        public var ge: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ge?
        public var gh: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gh?
        public var gn: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn?
        public var gr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr?
        public var hr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr?
        public var hu: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu?
        public var id: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Id?
        public var ie: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie?
        public var `in`: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.In?
        public var `is`: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is?
        public var it: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It?
        public var jp: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp?
        public var ke: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ke?
        public var kg: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kg?
        public var kh: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kh?
        public var kr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kr?
        public var kz: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kz?
        public var la: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.La?
        public var lk: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lk?
        public var lt: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt?
        public var lu: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu?
        public var lv: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv?
        public var ma: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ma?
        public var md: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Md?
        public var me: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me?
        public var mk: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk?
        public var mr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr?
        public var mt: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt?
        public var mu: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mu?
        public var mx: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mx?
        public var my: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.My?
        public var ng: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ng?
        public var nl: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl?
        public var no: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No?
        public var np: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Np?
        public var nz: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz?
        public var om: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om?
        public var pe: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pe?
        public var ph: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ph?
        public var pl: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl?
        public var pt: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt?
        public var ro: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro?
        public var rs: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs?
        public var ru: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ru?
        public var sa: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sa?
        public var se: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se?
        public var sg: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg?
        public var si: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si?
        public var sk: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk?
        public var sn: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sn?
        public var sr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr?
        public var th: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Th?
        public var tj: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tj?
        public var tr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tr?
        public var tw: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tw?
        public var tz: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tz?
        public var ua: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ua?
        public var ug: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ug?
        public var us: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us?
        public var uy: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy?
        public var uz: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uz?
        public var vn: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Vn?
        public var za: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za?
        public var zm: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zm?
        public var zw: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw?

        @inline(never)
        public init(
            ae: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ae? = nil,
            al: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Al? = nil,
            am: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Am? = nil,
            ao: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ao? = nil,
            at: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.At? = nil,
            au: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Au? = nil,
            aw: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Aw? = nil,
            az: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Az? = nil,
            ba: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ba? = nil,
            bb: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bb? = nil,
            bd: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bd? = nil,
            be: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Be? = nil,
            bf: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bf? = nil,
            bg: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bg? = nil,
            bh: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bh? = nil,
            bj: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bj? = nil,
            bs: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bs? = nil,
            bw: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Bw? = nil,
            by: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.By? = nil,
            ca: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ca? = nil,
            cd: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cd? = nil,
            ch: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ch? = nil,
            ci: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ci? = nil,
            cl: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cl? = nil,
            cm: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cm? = nil,
            co: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Co? = nil,
            cr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cr? = nil,
            cv: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cv? = nil,
            cy: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cy? = nil,
            cz: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Cz? = nil,
            de: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.De? = nil,
            dk: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Dk? = nil,
            ec: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ec? = nil,
            ee: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ee? = nil,
            eg: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Eg? = nil,
            es: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Es? = nil,
            et: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Et? = nil,
            fi: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fi? = nil,
            fr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Fr? = nil,
            gb: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gb? = nil,
            ge: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ge? = nil,
            gh: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gh? = nil,
            gn: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gn? = nil,
            gr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Gr? = nil,
            hr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hr? = nil,
            hu: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Hu? = nil,
            id: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Id? = nil,
            ie: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ie? = nil,
            in: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.In? = nil,
            is: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Is? = nil,
            it: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.It? = nil,
            jp: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Jp? = nil,
            ke: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ke? = nil,
            kg: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kg? = nil,
            kh: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kh? = nil,
            kr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kr? = nil,
            kz: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Kz? = nil,
            la: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.La? = nil,
            lk: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lk? = nil,
            lt: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lt? = nil,
            lu: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lu? = nil,
            lv: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Lv? = nil,
            ma: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ma? = nil,
            md: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Md? = nil,
            me: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Me? = nil,
            mk: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mk? = nil,
            mr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mr? = nil,
            mt: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mt? = nil,
            mu: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mu? = nil,
            mx: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Mx? = nil,
            my: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.My? = nil,
            ng: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ng? = nil,
            nl: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nl? = nil,
            no: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.No? = nil,
            np: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Np? = nil,
            nz: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Nz? = nil,
            om: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Om? = nil,
            pe: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pe? = nil,
            ph: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ph? = nil,
            pl: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pl? = nil,
            pt: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Pt? = nil,
            ro: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ro? = nil,
            rs: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Rs? = nil,
            ru: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ru? = nil,
            sa: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sa? = nil,
            se: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Se? = nil,
            sg: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sg? = nil,
            si: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Si? = nil,
            sk: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sk? = nil,
            sn: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sn? = nil,
            sr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Sr? = nil,
            th: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Th? = nil,
            tj: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tj? = nil,
            tr: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tr? = nil,
            tw: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tw? = nil,
            tz: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Tz? = nil,
            ua: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ua? = nil,
            ug: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Ug? = nil,
            us: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Us? = nil,
            uy: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uy? = nil,
            uz: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Uz? = nil,
            vn: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Vn? = nil,
            za: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Za? = nil,
            zm: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zm? = nil,
            zw: StripeContracts8.Tax.Registrations.Request.Create.CountryOptions.Zw? = nil
        ) {
            self.ae = ae
            self.al = al
            self.am = am
            self.ao = ao
            self.at = at
            self.au = au
            self.aw = aw
            self.az = az
            self.ba = ba
            self.bb = bb
            self.bd = bd
            self.be = be
            self.bf = bf
            self.bg = bg
            self.bh = bh
            self.bj = bj
            self.bs = bs
            self.bw = bw
            self.by = by
            self.ca = ca
            self.cd = cd
            self.ch = ch
            self.ci = ci
            self.cl = cl
            self.cm = cm
            self.co = co
            self.cr = cr
            self.cv = cv
            self.cy = cy
            self.cz = cz
            self.de = de
            self.dk = dk
            self.ec = ec
            self.ee = ee
            self.eg = eg
            self.es = es
            self.et = et
            self.fi = fi
            self.fr = fr
            self.gb = gb
            self.ge = ge
            self.gh = gh
            self.gn = gn
            self.gr = gr
            self.hr = hr
            self.hu = hu
            self.id = id
            self.ie = ie
            self.`in` = `in`
            self.`is` = `is`
            self.it = it
            self.jp = jp
            self.ke = ke
            self.kg = kg
            self.kh = kh
            self.kr = kr
            self.kz = kz
            self.la = la
            self.lk = lk
            self.lt = lt
            self.lu = lu
            self.lv = lv
            self.ma = ma
            self.md = md
            self.me = me
            self.mk = mk
            self.mr = mr
            self.mt = mt
            self.mu = mu
            self.mx = mx
            self.my = my
            self.ng = ng
            self.nl = nl
            self.no = no
            self.np = np
            self.nz = nz
            self.om = om
            self.pe = pe
            self.ph = ph
            self.pl = pl
            self.pt = pt
            self.ro = ro
            self.rs = rs
            self.ru = ru
            self.sa = sa
            self.se = se
            self.sg = sg
            self.si = si
            self.sk = sk
            self.sn = sn
            self.sr = sr
            self.th = th
            self.tj = tj
            self.tr = tr
            self.tw = tw
            self.tz = tz
            self.ua = ua
            self.ug = ug
            self.us = us
            self.uy = uy
            self.uz = uz
            self.vn = vn
            self.za = za
            self.zm = zm
            self.zw = zw
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Tax.Registrations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Registrations.Request.Update.ActiveFrom {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts8.Tax.Registrations.Request.Update.ExpiresAt {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts8.Tax.Registrations.Request.Update {
    public indirect enum ActiveFrom: Hashable, Sendable, Form.Coded {
        case now(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts8.Tax.Registrations.Request.Update {
    public indirect enum ExpiresAt: Hashable, Sendable, Form.Coded {
        case now(String)
        case integer(Int64)
        case other(String)
    }
}
