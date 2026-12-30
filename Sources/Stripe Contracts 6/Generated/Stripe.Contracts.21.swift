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

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quotes: Quotes.Interface, Sendable {
        public protocol Interface {
            var computedUpfrontLineItems: StripeContracts6.Quotes.ComputedUpfrontLineItems { get }
            var lineItems: StripeContracts6.Quotes.LineItems { get }
            var pdf: StripeContracts6.Quotes.Pdf { get }
            func list(_ query: StripeContracts6.Quotes.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.Quotes.Reply.List
            func create(_ headers: StripeContracts6.Quotes.Request.CreateHeaders, _ request: StripeContracts6.Quotes.Request.Create) async throws(Stripe.Failure) -> Stripe.Quote
            func get(quote: String, _ query: StripeContracts6.Quotes.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Quote
            func update(quote: String, _ headers: StripeContracts6.Quotes.Request.UpdateHeaders, _ request: StripeContracts6.Quotes.Request.Update) async throws(Stripe.Failure) -> Stripe.Quote
            func accept(quote: String, _ headers: StripeContracts6.Quotes.Request.AcceptHeaders, _ request: StripeContracts6.Quotes.Request.Accept) async throws(Stripe.Failure) -> Stripe.Quote
            func cancel(quote: String, _ headers: StripeContracts6.Quotes.Request.CancelHeaders, _ request: StripeContracts6.Quotes.Request.Cancel) async throws(Stripe.Failure) -> Stripe.Quote
            func finalize(quote: String, _ headers: StripeContracts6.Quotes.Request.FinalizeHeaders, _ request: StripeContracts6.Quotes.Request.Finalize) async throws(Stripe.Failure) -> Stripe.Quote
        }
    }
}

extension StripeContracts6.Quotes: HTTP.Interface {}

extension StripeContracts6.Quotes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/quotes"
        HTTP.Query.form(StripeContracts6.Quotes.Request.ListQuery.self)
    }
}

extension StripeContracts6.Quotes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/quotes"
        HTTP.Header.record(StripeContracts6.Quotes.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.Quotes.Request.Create.self)
    }
}

extension StripeContracts6.Quotes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/quotes"
        \.quote
        HTTP.Query.form(StripeContracts6.Quotes.Request.GetQuery.self)
    }
}

extension StripeContracts6.Quotes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/quotes"
        \.quote
        HTTP.Header.record(StripeContracts6.Quotes.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.Quotes.Request.Update.self)
    }
}

extension StripeContracts6.Quotes.Accept: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/quotes"
        \.quote
        "accept"
        HTTP.Header.record(StripeContracts6.Quotes.Request.AcceptHeaders.self)
        HTTP.Body.form(StripeContracts6.Quotes.Request.Accept.self)
    }
}

extension StripeContracts6.Quotes.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/quotes"
        \.quote
        "cancel"
        HTTP.Header.record(StripeContracts6.Quotes.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts6.Quotes.Request.Cancel.self)
    }
}

extension StripeContracts6.Quotes.Finalize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/quotes"
        \.quote
        "finalize"
        HTTP.Header.record(StripeContracts6.Quotes.Request.FinalizeHeaders.self)
        HTTP.Body.form(StripeContracts6.Quotes.Request.Finalize.self)
    }
}

extension StripeContracts6.Quotes {
    public enum Request {}
}

extension StripeContracts6.Quotes.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var customer: String?
        public var customerAccount: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts6.Quotes.Request.ListQuery.Status?
        public var testClock: String?

        public init(
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts6.Quotes.Request.ListQuery.Status? = nil,
            testClock: String? = nil
        ) {
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
            self.testClock = testClock
        }
    }
}

extension StripeContracts6.Quotes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Quotes.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var applicationFeeAmount: Stripe.Change<Int64>?
        public var applicationFeePercent: Stripe.Change<Double>?
        public var automaticTax: StripeContracts6.Quotes.Request.Create.AutomaticTax?
        public var collectionMethod: StripeContracts6.Quotes.Request.Create.CollectionMethod?
        public var customer: String?
        public var customerAccount: String?
        public var defaultTaxRates: Stripe.Change<[String]>?
        public var description: Stripe.Change<String>?
        public var discounts: Stripe.Change<[StripeContracts6.Quotes.Request.Create.Discounts]>?
        public var expand: [String]?
        public var expiresAt: Int64?
        public var footer: Stripe.Change<String>?
        public var fromQuote: StripeContracts6.Quotes.Request.Create.FromQuote?
        public var header: Stripe.Change<String>?
        public var invoiceSettings: StripeContracts6.Quotes.Request.Create.InvoiceSettings?
        public var lineItems: [StripeContracts6.Quotes.Request.Create.LineItems]?
        public var metadata: [String: String]?
        public var onBehalfOf: Stripe.Change<String>?
        public var subscriptionData: StripeContracts6.Quotes.Request.Create.SubscriptionData?
        public var testClock: String?
        public var transferData: Stripe.Change<StripeContracts6.Quotes.Request.Create.TransferData>?

        public init(
            applicationFeeAmount: Stripe.Change<Int64>? = nil,
            applicationFeePercent: Stripe.Change<Double>? = nil,
            automaticTax: StripeContracts6.Quotes.Request.Create.AutomaticTax? = nil,
            collectionMethod: StripeContracts6.Quotes.Request.Create.CollectionMethod? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            defaultTaxRates: Stripe.Change<[String]>? = nil,
            description: Stripe.Change<String>? = nil,
            discounts: Stripe.Change<[StripeContracts6.Quotes.Request.Create.Discounts]>? = nil,
            expand: [String]? = nil,
            expiresAt: Int64? = nil,
            footer: Stripe.Change<String>? = nil,
            fromQuote: StripeContracts6.Quotes.Request.Create.FromQuote? = nil,
            header: Stripe.Change<String>? = nil,
            invoiceSettings: StripeContracts6.Quotes.Request.Create.InvoiceSettings? = nil,
            lineItems: [StripeContracts6.Quotes.Request.Create.LineItems]? = nil,
            metadata: [String: String]? = nil,
            onBehalfOf: Stripe.Change<String>? = nil,
            subscriptionData: StripeContracts6.Quotes.Request.Create.SubscriptionData? = nil,
            testClock: String? = nil,
            transferData: Stripe.Change<StripeContracts6.Quotes.Request.Create.TransferData>? = nil
        ) {
            self.applicationFeeAmount = applicationFeeAmount
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.collectionMethod = collectionMethod
            self.customer = customer
            self.customerAccount = customerAccount
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.discounts = discounts
            self.expand = expand
            self.expiresAt = expiresAt
            self.footer = footer
            self.fromQuote = fromQuote
            self.header = header
            self.invoiceSettings = invoiceSettings
            self.lineItems = lineItems
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.subscriptionData = subscriptionData
            self.testClock = testClock
            self.transferData = transferData
        }
    }
}

extension StripeContracts6.Quotes.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.Quotes.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Quotes.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var applicationFeeAmount: Stripe.Change<Int64>?
        public var applicationFeePercent: Stripe.Change<Double>?
        public var automaticTax: StripeContracts6.Quotes.Request.Update.AutomaticTax?
        public var collectionMethod: StripeContracts6.Quotes.Request.Update.CollectionMethod?
        public var customer: String?
        public var customerAccount: String?
        public var defaultTaxRates: Stripe.Change<[String]>?
        public var description: Stripe.Change<String>?
        public var discounts: Stripe.Change<[StripeContracts6.Quotes.Request.Update.Discounts]>?
        public var expand: [String]?
        public var expiresAt: Int64?
        public var footer: Stripe.Change<String>?
        public var header: Stripe.Change<String>?
        public var invoiceSettings: StripeContracts6.Quotes.Request.Update.InvoiceSettings?
        public var lineItems: [StripeContracts6.Quotes.Request.Update.LineItems]?
        public var metadata: [String: String]?
        public var onBehalfOf: Stripe.Change<String>?
        public var subscriptionData: StripeContracts6.Quotes.Request.Update.SubscriptionData?
        public var transferData: Stripe.Change<StripeContracts6.Quotes.Request.Update.TransferData>?

        public init(
            applicationFeeAmount: Stripe.Change<Int64>? = nil,
            applicationFeePercent: Stripe.Change<Double>? = nil,
            automaticTax: StripeContracts6.Quotes.Request.Update.AutomaticTax? = nil,
            collectionMethod: StripeContracts6.Quotes.Request.Update.CollectionMethod? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            defaultTaxRates: Stripe.Change<[String]>? = nil,
            description: Stripe.Change<String>? = nil,
            discounts: Stripe.Change<[StripeContracts6.Quotes.Request.Update.Discounts]>? = nil,
            expand: [String]? = nil,
            expiresAt: Int64? = nil,
            footer: Stripe.Change<String>? = nil,
            header: Stripe.Change<String>? = nil,
            invoiceSettings: StripeContracts6.Quotes.Request.Update.InvoiceSettings? = nil,
            lineItems: [StripeContracts6.Quotes.Request.Update.LineItems]? = nil,
            metadata: [String: String]? = nil,
            onBehalfOf: Stripe.Change<String>? = nil,
            subscriptionData: StripeContracts6.Quotes.Request.Update.SubscriptionData? = nil,
            transferData: Stripe.Change<StripeContracts6.Quotes.Request.Update.TransferData>? = nil
        ) {
            self.applicationFeeAmount = applicationFeeAmount
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.collectionMethod = collectionMethod
            self.customer = customer
            self.customerAccount = customerAccount
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.discounts = discounts
            self.expand = expand
            self.expiresAt = expiresAt
            self.footer = footer
            self.header = header
            self.invoiceSettings = invoiceSettings
            self.lineItems = lineItems
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.subscriptionData = subscriptionData
            self.transferData = transferData
        }
    }
}

extension StripeContracts6.Quotes.Request {
    public struct AcceptHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Quotes.Request {
    @Form(keys: .snake)
    public struct Accept: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.Quotes.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Quotes.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.Quotes.Request {
    public struct FinalizeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Quotes.Request {
    @Form(keys: .snake)
    public struct Finalize: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var expiresAt: Int64?

        public init(expand: [String]? = nil, expiresAt: Int64? = nil) {
            self.expand = expand
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts6.Quotes {
    public enum Reply {}
}

extension StripeContracts6.Quotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Quote]
        public var hasMore: Bool
        public let object: StripeContracts6.Quotes.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Quote], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Quote], hasMore: Bool, object: StripeContracts6.Quotes.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.Quotes.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accepted
        case canceled
        case draft
        case open
    }
}

extension StripeContracts6.Quotes.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.Quotes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Quotes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Quotes.Request.Create.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Create.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts6.Quotes.Request.Create.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.Quotes.Request.Create.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts6.Quotes.Request.Create.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts6.Quotes.Request.Create.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Create.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Create.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts6.Quotes.Request.Create.InvoiceSettings {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts6.Quotes.Request.Create.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.Quotes.Request.Create.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts6.Quotes.Request.Create.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts6.Quotes.Request.Create.LineItems.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Create.LineItems.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts6.Quotes.Request.Create.LineItems.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Create.LineItems.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts6.Quotes.Request.Create.LineItems.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts6.Quotes.Request.Create.LineItems.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts6.Quotes.Request.Create.LineItems.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts6.Quotes.Request.Create.LineItems {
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

extension StripeContracts6.Quotes.Request.Create.LineItems {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var recurring: StripeContracts6.Quotes.Request.Create.LineItems.PriceData.Recurring?
        public var taxBehavior: StripeContracts6.Quotes.Request.Create.LineItems.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            recurring: StripeContracts6.Quotes.Request.Create.LineItems.PriceData.Recurring? = nil,
            taxBehavior: StripeContracts6.Quotes.Request.Create.LineItems.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode.Flexible.ProrationDiscounts {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode.Flexible {
    public enum ProrationDiscounts: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case included
        case itemized
    }
}

extension StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode {
    @Form(keys: .snake)
    public struct Flexible: Hashable, Sendable, Form.Coded {
        public var prorationDiscounts: StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode.Flexible.ProrationDiscounts?

        public init(prorationDiscounts: StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode.Flexible.ProrationDiscounts? = nil) {
            self.prorationDiscounts = prorationDiscounts
        }
    }
}

extension StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case classic
        case flexible
    }
}

extension StripeContracts6.Quotes.Request.Create.SubscriptionData.EffectiveDate {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .currentPeriodEnd(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .currentPeriodEnd(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts6.Quotes.Request.Create.SubscriptionData {
    @Form(keys: .snake)
    public struct BillingMode: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode.TypeValue
        public var flexible: StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode.Flexible?

        public init(
            type: StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode.TypeValue,
            flexible: StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode.Flexible? = nil
        ) {
            self.type = type
            self.flexible = flexible
        }
    }
}

extension StripeContracts6.Quotes.Request.Create.SubscriptionData {
    public indirect enum EffectiveDate: Hashable, Sendable, Form.Coded {
        case currentPeriodEnd(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts6.Quotes.Request.Create {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts6.Quotes.Request.Create.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts6.Quotes.Request.Create.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts6.Quotes.Request.Create {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts6.Quotes.Request.Create {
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

extension StripeContracts6.Quotes.Request.Create {
    @Form(keys: .snake)
    public struct FromQuote: Hashable, Sendable, Form.Coded {
        public var quote: String
        public var isRevision: Bool?

        public init(quote: String, isRevision: Bool? = nil) {
            self.quote = quote
            self.isRevision = isRevision
        }
    }
}

extension StripeContracts6.Quotes.Request.Create {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var customFields: Stripe.Change<[StripeContracts6.Quotes.Request.Create.InvoiceSettings.CustomFields]>?
        public var daysUntilDue: Int64?
        public var description: Stripe.Change<String>?
        public var footer: Stripe.Change<String>?
        public var issuer: StripeContracts6.Quotes.Request.Create.InvoiceSettings.Issuer?

        public init(
            customFields: Stripe.Change<[StripeContracts6.Quotes.Request.Create.InvoiceSettings.CustomFields]>? = nil,
            daysUntilDue: Int64? = nil,
            description: Stripe.Change<String>? = nil,
            footer: Stripe.Change<String>? = nil,
            issuer: StripeContracts6.Quotes.Request.Create.InvoiceSettings.Issuer? = nil
        ) {
            self.customFields = customFields
            self.daysUntilDue = daysUntilDue
            self.description = description
            self.footer = footer
            self.issuer = issuer
        }
    }
}

extension StripeContracts6.Quotes.Request.Create {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var discounts: Stripe.Change<[StripeContracts6.Quotes.Request.Create.LineItems.Discounts]>?
        public var price: String?
        public var priceData: StripeContracts6.Quotes.Request.Create.LineItems.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            discounts: Stripe.Change<[StripeContracts6.Quotes.Request.Create.LineItems.Discounts]>? = nil,
            price: String? = nil,
            priceData: StripeContracts6.Quotes.Request.Create.LineItems.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.discounts = discounts
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts6.Quotes.Request.Create {
    @Form(keys: .snake)
    public struct SubscriptionData: Hashable, Sendable, Form.Coded {
        public var billingMode: StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode?
        public var description: String?
        public var effectiveDate: Stripe.Change<StripeContracts6.Quotes.Request.Create.SubscriptionData.EffectiveDate>?
        public var metadata: [String: String]?
        public var trialPeriodDays: Stripe.Change<Int64>?

        public init(
            billingMode: StripeContracts6.Quotes.Request.Create.SubscriptionData.BillingMode? = nil,
            description: String? = nil,
            effectiveDate: Stripe.Change<StripeContracts6.Quotes.Request.Create.SubscriptionData.EffectiveDate>? = nil,
            metadata: [String: String]? = nil,
            trialPeriodDays: Stripe.Change<Int64>? = nil
        ) {
            self.billingMode = billingMode
            self.description = description
            self.effectiveDate = effectiveDate
            self.metadata = metadata
            self.trialPeriodDays = trialPeriodDays
        }
    }
}

extension StripeContracts6.Quotes.Request.Create {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amount: Int64?
        public var amountPercent: Double?

        public init(destination: String, amount: Int64? = nil, amountPercent: Double? = nil) {
            self.destination = destination
            self.amount = amount
            self.amountPercent = amountPercent
        }
    }
}

extension StripeContracts6.Quotes.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Quotes.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Quotes.Request.Update.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Update.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts6.Quotes.Request.Update.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.Quotes.Request.Update.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts6.Quotes.Request.Update.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts6.Quotes.Request.Update.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Update.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Update.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts6.Quotes.Request.Update.InvoiceSettings {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts6.Quotes.Request.Update.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts6.Quotes.Request.Update.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts6.Quotes.Request.Update.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts6.Quotes.Request.Update.LineItems.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Update.LineItems.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts6.Quotes.Request.Update.LineItems.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.Request.Update.LineItems.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts6.Quotes.Request.Update.LineItems.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts6.Quotes.Request.Update.LineItems.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts6.Quotes.Request.Update.LineItems.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts6.Quotes.Request.Update.LineItems {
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

extension StripeContracts6.Quotes.Request.Update.LineItems {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var recurring: StripeContracts6.Quotes.Request.Update.LineItems.PriceData.Recurring?
        public var taxBehavior: StripeContracts6.Quotes.Request.Update.LineItems.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            recurring: StripeContracts6.Quotes.Request.Update.LineItems.PriceData.Recurring? = nil,
            taxBehavior: StripeContracts6.Quotes.Request.Update.LineItems.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts6.Quotes.Request.Update.SubscriptionData.EffectiveDate {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .currentPeriodEnd(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .currentPeriodEnd(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts6.Quotes.Request.Update.SubscriptionData {
    public indirect enum EffectiveDate: Hashable, Sendable, Form.Coded {
        case currentPeriodEnd(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts6.Quotes.Request.Update {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts6.Quotes.Request.Update.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts6.Quotes.Request.Update.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts6.Quotes.Request.Update {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts6.Quotes.Request.Update {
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

extension StripeContracts6.Quotes.Request.Update {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var customFields: Stripe.Change<[StripeContracts6.Quotes.Request.Update.InvoiceSettings.CustomFields]>?
        public var daysUntilDue: Int64?
        public var description: Stripe.Change<String>?
        public var footer: Stripe.Change<String>?
        public var issuer: StripeContracts6.Quotes.Request.Update.InvoiceSettings.Issuer?

        public init(
            customFields: Stripe.Change<[StripeContracts6.Quotes.Request.Update.InvoiceSettings.CustomFields]>? = nil,
            daysUntilDue: Int64? = nil,
            description: Stripe.Change<String>? = nil,
            footer: Stripe.Change<String>? = nil,
            issuer: StripeContracts6.Quotes.Request.Update.InvoiceSettings.Issuer? = nil
        ) {
            self.customFields = customFields
            self.daysUntilDue = daysUntilDue
            self.description = description
            self.footer = footer
            self.issuer = issuer
        }
    }
}

extension StripeContracts6.Quotes.Request.Update {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var discounts: Stripe.Change<[StripeContracts6.Quotes.Request.Update.LineItems.Discounts]>?
        public var id: String?
        public var price: String?
        public var priceData: StripeContracts6.Quotes.Request.Update.LineItems.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            discounts: Stripe.Change<[StripeContracts6.Quotes.Request.Update.LineItems.Discounts]>? = nil,
            id: String? = nil,
            price: String? = nil,
            priceData: StripeContracts6.Quotes.Request.Update.LineItems.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.discounts = discounts
            self.id = id
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts6.Quotes.Request.Update {
    @Form(keys: .snake)
    public struct SubscriptionData: Hashable, Sendable, Form.Coded {
        public var description: Stripe.Change<String>?
        public var effectiveDate: Stripe.Change<StripeContracts6.Quotes.Request.Update.SubscriptionData.EffectiveDate>?
        public var metadata: [String: String]?
        public var trialPeriodDays: Stripe.Change<Int64>?

        public init(
            description: Stripe.Change<String>? = nil,
            effectiveDate: Stripe.Change<StripeContracts6.Quotes.Request.Update.SubscriptionData.EffectiveDate>? = nil,
            metadata: [String: String]? = nil,
            trialPeriodDays: Stripe.Change<Int64>? = nil
        ) {
            self.description = description
            self.effectiveDate = effectiveDate
            self.metadata = metadata
            self.trialPeriodDays = trialPeriodDays
        }
    }
}

extension StripeContracts6.Quotes.Request.Update {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amount: Int64?
        public var amountPercent: Double?

        public init(destination: String, amount: Int64? = nil, amountPercent: Double? = nil) {
            self.destination = destination
            self.amount = amount
            self.amountPercent = amountPercent
        }
    }
}

extension StripeContracts6.Quotes.Request.AcceptHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Quotes.Request.AcceptHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Quotes.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Quotes.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Quotes.Request.FinalizeHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Quotes.Request.FinalizeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
