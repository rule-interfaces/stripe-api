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
public import Stripe_Types_7

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoiceitems: Invoiceitems.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.Invoiceitems.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.Invoiceitems.Reply.List
            func create(_ headers: StripeContracts4.Invoiceitems.Request.CreateHeaders, _ request: StripeContracts4.Invoiceitems.Request.Create) async throws(Stripe.Failure) -> Stripe.Invoiceitem
            func get(invoiceitem: String, _ query: StripeContracts4.Invoiceitems.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Invoiceitem
            func update(
                invoiceitem: String,
                _ headers: StripeContracts4.Invoiceitems.Request.UpdateHeaders,
                _ request: StripeContracts4.Invoiceitems.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.Invoiceitem
            func delete(invoiceitem: String) async throws(Stripe.Failure) -> Stripe.DeletedInvoiceitem
        }
    }
}

extension StripeContracts4.Invoiceitems: HTTP.Interface {}

extension StripeContracts4.Invoiceitems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/invoiceitems"
        HTTP.Query.form(StripeContracts4.Invoiceitems.Request.ListQuery.self)
    }
}

extension StripeContracts4.Invoiceitems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoiceitems"
        HTTP.Header.record(StripeContracts4.Invoiceitems.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoiceitems.Request.Create.self)
    }
}

extension StripeContracts4.Invoiceitems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/invoiceitems"
        \.invoiceitem
        HTTP.Query.form(StripeContracts4.Invoiceitems.Request.GetQuery.self)
    }
}

extension StripeContracts4.Invoiceitems.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoiceitems"
        \.invoiceitem
        HTTP.Header.record(StripeContracts4.Invoiceitems.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoiceitems.Request.Update.self)
    }
}

extension StripeContracts4.Invoiceitems.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/invoiceitems"
        \.invoiceitem
    }
}

extension StripeContracts4.Invoiceitems {
    public enum Request {}
}

extension StripeContracts4.Invoiceitems.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts4.Invoiceitems.Request.ListQuery.Created?
        public var customer: String?
        public var customerAccount: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var invoice: String?
        public var limit: Int64?
        public var pending: Bool?
        public var startingAfter: String?

        public init(
            created: StripeContracts4.Invoiceitems.Request.ListQuery.Created? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            invoice: String? = nil,
            limit: Int64? = nil,
            pending: Bool? = nil,
            startingAfter: String? = nil
        ) {
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.invoice = invoice
            self.limit = limit
            self.pending = pending
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts4.Invoiceitems.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoiceitems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customer: String?
        public var customerAccount: String?
        public var description: String?
        public var discountable: Bool?
        public var discounts: Stripe.Change<[StripeContracts4.Invoiceitems.Request.Create.Discounts]>?
        public var expand: [String]?
        public var invoice: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var period: StripeContracts4.Invoiceitems.Request.Create.Period?
        public var priceData: StripeContracts4.Invoiceitems.Request.Create.PriceData?
        public var pricing: StripeContracts4.Invoiceitems.Request.Create.Pricing?
        public var quantity: Int64?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var subscription: String?
        public var taxBehavior: StripeContracts4.Invoiceitems.Request.Create.TaxBehavior?
        public var taxCode: Stripe.Change<String>?
        public var taxRates: [String]?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            amount: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            description: String? = nil,
            discountable: Bool? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoiceitems.Request.Create.Discounts]>? = nil,
            expand: [String]? = nil,
            invoice: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            period: StripeContracts4.Invoiceitems.Request.Create.Period? = nil,
            priceData: StripeContracts4.Invoiceitems.Request.Create.PriceData? = nil,
            pricing: StripeContracts4.Invoiceitems.Request.Create.Pricing? = nil,
            quantity: Int64? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            subscription: String? = nil,
            taxBehavior: StripeContracts4.Invoiceitems.Request.Create.TaxBehavior? = nil,
            taxCode: Stripe.Change<String>? = nil,
            taxRates: [String]? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.customer = customer
            self.customerAccount = customerAccount
            self.description = description
            self.discountable = discountable
            self.discounts = discounts
            self.expand = expand
            self.invoice = invoice
            self.metadata = metadata
            self.period = period
            self.priceData = priceData
            self.pricing = pricing
            self.quantity = quantity
            self.quantityDecimal = quantityDecimal
            self.subscription = subscription
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.taxRates = taxRates
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoiceitems.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Invoiceitems.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoiceitems.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var description: String?
        public var discountable: Bool?
        public var discounts: Stripe.Change<[StripeContracts4.Invoiceitems.Request.Update.Discounts]>?
        public var expand: [String]?
        public var invoicingRules: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var period: StripeContracts4.Invoiceitems.Request.Update.Period?
        public var priceData: StripeContracts4.Invoiceitems.Request.Update.PriceData?
        public var pricing: StripeContracts4.Invoiceitems.Request.Update.Pricing?
        public var quantity: Int64?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var taxBehavior: StripeContracts4.Invoiceitems.Request.Update.TaxBehavior?
        public var taxCode: Stripe.Change<String>?
        public var taxRates: Stripe.Change<[String]>?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            amount: Int64? = nil,
            description: String? = nil,
            discountable: Bool? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoiceitems.Request.Update.Discounts]>? = nil,
            expand: [String]? = nil,
            invoicingRules: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            period: StripeContracts4.Invoiceitems.Request.Update.Period? = nil,
            priceData: StripeContracts4.Invoiceitems.Request.Update.PriceData? = nil,
            pricing: StripeContracts4.Invoiceitems.Request.Update.Pricing? = nil,
            quantity: Int64? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            taxBehavior: StripeContracts4.Invoiceitems.Request.Update.TaxBehavior? = nil,
            taxCode: Stripe.Change<String>? = nil,
            taxRates: Stripe.Change<[String]>? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.amount = amount
            self.description = description
            self.discountable = discountable
            self.discounts = discounts
            self.expand = expand
            self.invoicingRules = invoicingRules
            self.metadata = metadata
            self.period = period
            self.priceData = priceData
            self.pricing = pricing
            self.quantity = quantity
            self.quantityDecimal = quantityDecimal
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.taxRates = taxRates
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoiceitems {
    public enum Reply {}
}

extension StripeContracts4.Invoiceitems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Invoiceitem]
        public var hasMore: Bool
        public let object: StripeContracts4.Invoiceitems.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Invoiceitem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Invoiceitem], hasMore: Bool, object: StripeContracts4.Invoiceitems.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.Invoiceitems.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts4.Invoiceitems.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts4.Invoiceitems.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts4.Invoiceitems.Request.ListQuery.Created {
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

extension StripeContracts4.Invoiceitems.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts4.Invoiceitems.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts4.Invoiceitems.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoiceitems.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts4.Invoiceitems.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoiceitems.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoiceitems.Request.Create.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoiceitems.Request.Create.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoiceitems.Request.Create.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoiceitems.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoiceitems.Request.Create {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
        public var end: Int64
        public var start: Int64

        public init(end: Int64, start: Int64) {
            self.end = end
            self.start = start
        }
    }
}

extension StripeContracts4.Invoiceitems.Request.Create {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var taxBehavior: StripeContracts4.Invoiceitems.Request.Create.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            taxBehavior: StripeContracts4.Invoiceitems.Request.Create.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoiceitems.Request.Create {
    @Form(keys: .snake)
    public struct Pricing: Hashable, Sendable, Form.Coded {
        public var price: String?

        public init(price: String? = nil) {
            self.price = price
        }
    }
}

extension StripeContracts4.Invoiceitems.Request.Create {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoiceitems.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoiceitems.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoiceitems.Request.Update.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoiceitems.Request.Update.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoiceitems.Request.Update.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoiceitems.Request.Update {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoiceitems.Request.Update {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
        public var end: Int64
        public var start: Int64

        public init(end: Int64, start: Int64) {
            self.end = end
            self.start = start
        }
    }
}

extension StripeContracts4.Invoiceitems.Request.Update {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var taxBehavior: StripeContracts4.Invoiceitems.Request.Update.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            taxBehavior: StripeContracts4.Invoiceitems.Request.Update.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoiceitems.Request.Update {
    @Form(keys: .snake)
    public struct Pricing: Hashable, Sendable, Form.Coded {
        public var price: String?

        public init(price: String? = nil) {
            self.price = price
        }
    }
}

extension StripeContracts4.Invoiceitems.Request.Update {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}
