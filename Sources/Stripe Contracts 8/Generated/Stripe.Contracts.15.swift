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
public import Stripe_Types_5

extension StripeContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaxRates: TaxRates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts8.TaxRates.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts8.TaxRates.Reply.List
            func create(_ headers: StripeContracts8.TaxRates.Request.CreateHeaders, _ request: StripeContracts8.TaxRates.Request.Create) async throws(Stripe.Failure) -> Stripe.TaxRate
            func get(taxRate: String, _ query: StripeContracts8.TaxRates.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TaxRate
            func update(taxRate: String, _ headers: StripeContracts8.TaxRates.Request.UpdateHeaders, _ request: StripeContracts8.TaxRates.Request.Update) async throws(Stripe.Failure) -> Stripe.TaxRate
        }
    }
}

extension StripeContracts8.TaxRates: HTTP.Interface {}

extension StripeContracts8.TaxRates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax_rates"
        HTTP.Query.form(StripeContracts8.TaxRates.Request.ListQuery.self)
    }
}

extension StripeContracts8.TaxRates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tax_rates"
        HTTP.Header.record(StripeContracts8.TaxRates.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.TaxRates.Request.Create.self)
    }
}

extension StripeContracts8.TaxRates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax_rates"
        \.taxRate
        HTTP.Query.form(StripeContracts8.TaxRates.Request.GetQuery.self)
    }
}

extension StripeContracts8.TaxRates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tax_rates"
        \.taxRate
        HTTP.Header.record(StripeContracts8.TaxRates.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts8.TaxRates.Request.Update.self)
    }
}

extension StripeContracts8.TaxRates {
    public enum Request {}
}

extension StripeContracts8.TaxRates.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var created: StripeContracts8.TaxRates.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var inclusive: Bool?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            active: Bool? = nil,
            created: StripeContracts8.TaxRates.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            inclusive: Bool? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.active = active
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.inclusive = inclusive
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts8.TaxRates.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.TaxRates.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var displayName: String
        public var inclusive: Bool
        public var percentage: Double
        public var active: Bool?
        public var country: String?
        public var description: String?
        public var expand: [String]?
        public var jurisdiction: String?
        public var metadata: [String: String]?
        public var state: String?
        public var taxType: StripeContracts8.TaxRates.Request.Create.TaxType?

        public init(
            displayName: String,
            inclusive: Bool,
            percentage: Double,
            active: Bool? = nil,
            country: String? = nil,
            description: String? = nil,
            expand: [String]? = nil,
            jurisdiction: String? = nil,
            metadata: [String: String]? = nil,
            state: String? = nil,
            taxType: StripeContracts8.TaxRates.Request.Create.TaxType? = nil
        ) {
            self.displayName = displayName
            self.inclusive = inclusive
            self.percentage = percentage
            self.active = active
            self.country = country
            self.description = description
            self.expand = expand
            self.jurisdiction = jurisdiction
            self.metadata = metadata
            self.state = state
            self.taxType = taxType
        }
    }
}

extension StripeContracts8.TaxRates.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.TaxRates.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.TaxRates.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var country: String?
        public var description: String?
        public var displayName: String?
        public var expand: [String]?
        public var jurisdiction: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var state: String?
        public var taxType: StripeContracts8.TaxRates.Request.Update.TaxType?

        public init(
            active: Bool? = nil,
            country: String? = nil,
            description: String? = nil,
            displayName: String? = nil,
            expand: [String]? = nil,
            jurisdiction: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            state: String? = nil,
            taxType: StripeContracts8.TaxRates.Request.Update.TaxType? = nil
        ) {
            self.active = active
            self.country = country
            self.description = description
            self.displayName = displayName
            self.expand = expand
            self.jurisdiction = jurisdiction
            self.metadata = metadata
            self.state = state
            self.taxType = taxType
        }
    }
}

extension StripeContracts8.TaxRates {
    public enum Reply {}
}

extension StripeContracts8.TaxRates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TaxRate]
        public var hasMore: Bool
        public let object: StripeContracts8.TaxRates.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TaxRate], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TaxRate], hasMore: Bool, object: StripeContracts8.TaxRates.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts8.TaxRates.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts8.TaxRates.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts8.TaxRates.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts8.TaxRates.Request.ListQuery.Created {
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

extension StripeContracts8.TaxRates.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts8.TaxRates.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts8.TaxRates.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.TaxRates.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts8.TaxRates.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.TaxRates.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.TaxRates.Request.Create.TaxType {
    public var description: String { rawValue }
}

extension StripeContracts8.TaxRates.Request.Create {
    public enum TaxType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case admissionsTax = "admissions_tax"
        case amusementTax = "amusement_tax"
        case attendanceTax = "attendance_tax"
        case communicationsTax = "communications_tax"
        case digitalExciseTax = "digital_excise_tax"
        case entertainmentTax = "entertainment_tax"
        case getFund = "get_fund"
        case grossReceiptsTax = "gross_receipts_tax"
        case gst
        case hospitalityTax = "hospitality_tax"
        case hst
        case igst
        case jct
        case leaseTax = "lease_tax"
        case luxuryTax = "luxury_tax"
        case massTransitParkingTax = "mass_transit_parking_tax"
        case nhil
        case parkingTax = "parking_tax"
        case pst
        case qst
        case resortTax = "resort_tax"
        case retailDeliveryFee = "retail_delivery_fee"
        case rst
        case salesTax = "sales_tax"
        case serviceTax = "service_tax"
        case tourismTax = "tourism_tax"
        case utilityUsersTax = "utility_users_tax"
        case vat
    }
}

extension StripeContracts8.TaxRates.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.TaxRates.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.TaxRates.Request.Update.TaxType {
    public var description: String { rawValue }
}

extension StripeContracts8.TaxRates.Request.Update {
    public enum TaxType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case admissionsTax = "admissions_tax"
        case amusementTax = "amusement_tax"
        case attendanceTax = "attendance_tax"
        case communicationsTax = "communications_tax"
        case digitalExciseTax = "digital_excise_tax"
        case entertainmentTax = "entertainment_tax"
        case getFund = "get_fund"
        case grossReceiptsTax = "gross_receipts_tax"
        case gst
        case hospitalityTax = "hospitality_tax"
        case hst
        case igst
        case jct
        case leaseTax = "lease_tax"
        case luxuryTax = "luxury_tax"
        case massTransitParkingTax = "mass_transit_parking_tax"
        case nhil
        case parkingTax = "parking_tax"
        case pst
        case qst
        case resortTax = "resort_tax"
        case retailDeliveryFee = "retail_delivery_fee"
        case rst
        case salesTax = "sales_tax"
        case serviceTax = "service_tax"
        case tourismTax = "tourism_tax"
        case utilityUsersTax = "utility_users_tax"
        case vat
    }
}
