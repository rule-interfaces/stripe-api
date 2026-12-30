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
public import Stripe_Types_7

extension StripeContracts4.Invoices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lines: Lines.Interface, Sendable {
        public protocol Interface {
            func list(invoice: String, _ query: StripeContracts4.Invoices.Lines.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.Invoices.Lines.Reply.List
            func update(
                invoice: String,
                lineItemId: String,
                _ headers: StripeContracts4.Invoices.Lines.Request.UpdateHeaders,
                _ request: StripeContracts4.Invoices.Lines.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.LineItem
        }
    }
}

extension StripeContracts4.Invoices.Lines: HTTP.Interface {}

extension StripeContracts4.Invoices.Lines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/invoices"
        \.invoice
        "lines"
        HTTP.Query.form(StripeContracts4.Invoices.Lines.Request.ListQuery.self)
    }
}

extension StripeContracts4.Invoices.Lines.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        \.invoice
        "lines"
        \.lineItemId
        HTTP.Header.record(StripeContracts4.Invoices.Lines.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.Lines.Request.Update.self)
    }
}

extension StripeContracts4.Invoices.Lines {
    public enum Request {}
}

extension StripeContracts4.Invoices.Lines.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts4.Invoices.Lines.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Lines.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var description: String?
        public var discountable: Bool?
        public var discounts: Stripe.Change<[StripeContracts4.Invoices.Lines.Request.Update.Discounts]>?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var period: StripeContracts4.Invoices.Lines.Request.Update.Period?
        public var priceData: StripeContracts4.Invoices.Lines.Request.Update.PriceData?
        public var pricing: StripeContracts4.Invoices.Lines.Request.Update.Pricing?
        public var quantity: Int64?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var taxAmounts: Stripe.Change<[StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts]>?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            amount: Int64? = nil,
            description: String? = nil,
            discountable: Bool? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoices.Lines.Request.Update.Discounts]>? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            period: StripeContracts4.Invoices.Lines.Request.Update.Period? = nil,
            priceData: StripeContracts4.Invoices.Lines.Request.Update.PriceData? = nil,
            pricing: StripeContracts4.Invoices.Lines.Request.Update.Pricing? = nil,
            quantity: Int64? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            taxAmounts: Stripe.Change<[StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts]>? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.amount = amount
            self.description = description
            self.discountable = discountable
            self.discounts = discounts
            self.expand = expand
            self.metadata = metadata
            self.period = period
            self.priceData = priceData
            self.pricing = pricing
            self.quantity = quantity
            self.quantityDecimal = quantityDecimal
            self.taxAmounts = taxAmounts
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts4.Invoices.Lines {
    public enum Reply {}
}

extension StripeContracts4.Invoices.Lines.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.LineItem]
        public var hasMore: Bool
        public let object: StripeContracts4.Invoices.Lines.Reply.List.Object
        public var url: String

        public init(data: [Stripe.LineItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.LineItem], hasMore: Bool, object: StripeContracts4.Invoices.Lines.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.Invoices.Lines.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Lines.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts4.Invoices.Lines.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.Lines.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.Lines.Request.Update.PriceData.ProductData {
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

extension StripeContracts4.Invoices.Lines.Request.Update.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Lines.Request.Update.PriceData {
    @Form(keys: .snake)
    public struct ProductData: Hashable, Sendable, Form.Coded {
        public var name: String
        public var description: String?
        public var images: [String]?
        public var metadata: [String: String]?
        public var taxCode: String?
        public var taxDetails: StripeContracts4.Invoices.Lines.Request.Update.PriceData.ProductData.TaxDetails?
        public var unitLabel: String?

        public init(
            name: String,
            description: String? = nil,
            images: [String]? = nil,
            metadata: [String: String]? = nil,
            taxCode: String? = nil,
            taxDetails: StripeContracts4.Invoices.Lines.Request.Update.PriceData.ProductData.TaxDetails? = nil,
            unitLabel: String? = nil
        ) {
            self.name = name
            self.description = description
            self.images = images
            self.metadata = metadata
            self.taxCode = taxCode
            self.taxDetails = taxDetails
            self.unitLabel = unitLabel
        }
    }
}

extension StripeContracts4.Invoices.Lines.Request.Update.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxRateData.JurisdictionLevel {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxRateData.TaxType {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxRateData {
    public enum JurisdictionLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case city
        case country
        case county
        case district
        case multiple
        case state
    }
}

extension StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxRateData {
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

extension StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxabilityReason {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts {
    @Form(keys: .snake)
    public struct TaxRateData: Hashable, Sendable, Form.Coded {
        public var displayName: String
        public var inclusive: Bool
        public var percentage: Double
        public var country: String?
        public var description: String?
        public var jurisdiction: String?
        public var jurisdictionLevel: StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxRateData.JurisdictionLevel?
        public var state: String?
        public var taxType: StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxRateData.TaxType?

        public init(
            displayName: String,
            inclusive: Bool,
            percentage: Double,
            country: String? = nil,
            description: String? = nil,
            jurisdiction: String? = nil,
            jurisdictionLevel: StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxRateData.JurisdictionLevel? = nil,
            state: String? = nil,
            taxType: StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxRateData.TaxType? = nil
        ) {
            self.displayName = displayName
            self.inclusive = inclusive
            self.percentage = percentage
            self.country = country
            self.description = description
            self.jurisdiction = jurisdiction
            self.jurisdictionLevel = jurisdictionLevel
            self.state = state
            self.taxType = taxType
        }
    }
}

extension StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts {
    public enum TaxabilityReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customerExempt = "customer_exempt"
        case notCollecting = "not_collecting"
        case notSubjectToTax = "not_subject_to_tax"
        case notSupported = "not_supported"
        case portionProductExempt = "portion_product_exempt"
        case portionReducedRated = "portion_reduced_rated"
        case portionStandardRated = "portion_standard_rated"
        case productExempt = "product_exempt"
        case productExemptHoliday = "product_exempt_holiday"
        case proportionallyRated = "proportionally_rated"
        case reducedRated = "reduced_rated"
        case reverseCharge = "reverse_charge"
        case standardRated = "standard_rated"
        case taxableBasisReduced = "taxable_basis_reduced"
        case zeroRated = "zero_rated"
    }
}

extension StripeContracts4.Invoices.Lines.Request.Update {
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

extension StripeContracts4.Invoices.Lines.Request.Update {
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

extension StripeContracts4.Invoices.Lines.Request.Update {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String?
        public var productData: StripeContracts4.Invoices.Lines.Request.Update.PriceData.ProductData?
        public var taxBehavior: StripeContracts4.Invoices.Lines.Request.Update.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String? = nil,
            productData: StripeContracts4.Invoices.Lines.Request.Update.PriceData.ProductData? = nil,
            taxBehavior: StripeContracts4.Invoices.Lines.Request.Update.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.productData = productData
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoices.Lines.Request.Update {
    @Form(keys: .snake)
    public struct Pricing: Hashable, Sendable, Form.Coded {
        public var price: String?

        public init(price: String? = nil) {
            self.price = price
        }
    }
}

extension StripeContracts4.Invoices.Lines.Request.Update {
    @Form(keys: .snake)
    public struct TaxAmounts: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var taxRateData: StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxRateData
        public var taxableAmount: Int64
        public var taxabilityReason: StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxabilityReason?

        public init(
            amount: Int64,
            taxRateData: StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxRateData,
            taxableAmount: Int64,
            taxabilityReason: StripeContracts4.Invoices.Lines.Request.Update.TaxAmounts.TaxabilityReason? = nil
        ) {
            self.amount = amount
            self.taxRateData = taxRateData
            self.taxableAmount = taxableAmount
            self.taxabilityReason = taxabilityReason
        }
    }
}
