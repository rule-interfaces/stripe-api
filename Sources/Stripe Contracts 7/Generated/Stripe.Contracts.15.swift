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

extension StripeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubscriptionItems: SubscriptionItems.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts7.SubscriptionItems.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts7.SubscriptionItems.Reply.List
            func create(
                _ headers: StripeContracts7.SubscriptionItems.Request.CreateHeaders,
                _ request: StripeContracts7.SubscriptionItems.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.SubscriptionItem
            func get(item: String, _ query: StripeContracts7.SubscriptionItems.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.SubscriptionItem
            func update(
                item: String,
                _ headers: StripeContracts7.SubscriptionItems.Request.UpdateHeaders,
                _ request: StripeContracts7.SubscriptionItems.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.SubscriptionItem
            func delete(item: String, _ request: StripeContracts7.SubscriptionItems.Request.Delete) async throws(Stripe.Failure) -> Stripe.DeletedSubscriptionItem
        }
    }
}

extension StripeContracts7.SubscriptionItems: HTTP.Interface {}

extension StripeContracts7.SubscriptionItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/subscription_items"
        HTTP.Query.form(StripeContracts7.SubscriptionItems.Request.ListQuery.self)
    }
}

extension StripeContracts7.SubscriptionItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/subscription_items"
        HTTP.Header.record(StripeContracts7.SubscriptionItems.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts7.SubscriptionItems.Request.Create.self)
    }
}

extension StripeContracts7.SubscriptionItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/subscription_items"
        \.item
        HTTP.Query.form(StripeContracts7.SubscriptionItems.Request.GetQuery.self)
    }
}

extension StripeContracts7.SubscriptionItems.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/subscription_items"
        \.item
        HTTP.Header.record(StripeContracts7.SubscriptionItems.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts7.SubscriptionItems.Request.Update.self)
    }
}

extension StripeContracts7.SubscriptionItems.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/subscription_items"
        \.item
        HTTP.Body.form(StripeContracts7.SubscriptionItems.Request.Delete.self)
    }
}

extension StripeContracts7.SubscriptionItems {
    public enum Request {}
}

extension StripeContracts7.SubscriptionItems.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var subscription: String
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(subscription: String, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.subscription = subscription
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var subscription: String
        public var billingThresholds: Stripe.Change<StripeContracts7.SubscriptionItems.Request.Create.BillingThresholds>?
        public var currentTrial: StripeContracts7.SubscriptionItems.Request.Create.CurrentTrial?
        public var discounts: Stripe.Change<[StripeContracts7.SubscriptionItems.Request.Create.Discounts]>?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var paymentBehavior: StripeContracts7.SubscriptionItems.Request.Create.PaymentBehavior?
        public var price: String?
        public var priceData: StripeContracts7.SubscriptionItems.Request.Create.PriceData?
        public var prorationBehavior: StripeContracts7.SubscriptionItems.Request.Create.ProrationBehavior?
        public var prorationDate: Int64?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            subscription: String,
            billingThresholds: Stripe.Change<StripeContracts7.SubscriptionItems.Request.Create.BillingThresholds>? = nil,
            currentTrial: StripeContracts7.SubscriptionItems.Request.Create.CurrentTrial? = nil,
            discounts: Stripe.Change<[StripeContracts7.SubscriptionItems.Request.Create.Discounts]>? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            paymentBehavior: StripeContracts7.SubscriptionItems.Request.Create.PaymentBehavior? = nil,
            price: String? = nil,
            priceData: StripeContracts7.SubscriptionItems.Request.Create.PriceData? = nil,
            prorationBehavior: StripeContracts7.SubscriptionItems.Request.Create.ProrationBehavior? = nil,
            prorationDate: Int64? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.subscription = subscription
            self.billingThresholds = billingThresholds
            self.currentTrial = currentTrial
            self.discounts = discounts
            self.expand = expand
            self.metadata = metadata
            self.paymentBehavior = paymentBehavior
            self.price = price
            self.priceData = priceData
            self.prorationBehavior = prorationBehavior
            self.prorationDate = prorationDate
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var billingThresholds: Stripe.Change<StripeContracts7.SubscriptionItems.Request.Update.BillingThresholds>?
        public var currentTrial: StripeContracts7.SubscriptionItems.Request.Update.CurrentTrial?
        public var discounts: Stripe.Change<[StripeContracts7.SubscriptionItems.Request.Update.Discounts]>?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var offSession: Bool?
        public var paymentBehavior: StripeContracts7.SubscriptionItems.Request.Update.PaymentBehavior?
        public var price: String?
        public var priceData: StripeContracts7.SubscriptionItems.Request.Update.PriceData?
        public var prorationBehavior: StripeContracts7.SubscriptionItems.Request.Update.ProrationBehavior?
        public var prorationDate: Int64?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            billingThresholds: Stripe.Change<StripeContracts7.SubscriptionItems.Request.Update.BillingThresholds>? = nil,
            currentTrial: StripeContracts7.SubscriptionItems.Request.Update.CurrentTrial? = nil,
            discounts: Stripe.Change<[StripeContracts7.SubscriptionItems.Request.Update.Discounts]>? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            offSession: Bool? = nil,
            paymentBehavior: StripeContracts7.SubscriptionItems.Request.Update.PaymentBehavior? = nil,
            price: String? = nil,
            priceData: StripeContracts7.SubscriptionItems.Request.Update.PriceData? = nil,
            prorationBehavior: StripeContracts7.SubscriptionItems.Request.Update.ProrationBehavior? = nil,
            prorationDate: Int64? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.billingThresholds = billingThresholds
            self.currentTrial = currentTrial
            self.discounts = discounts
            self.expand = expand
            self.metadata = metadata
            self.offSession = offSession
            self.paymentBehavior = paymentBehavior
            self.price = price
            self.priceData = priceData
            self.prorationBehavior = prorationBehavior
            self.prorationDate = prorationDate
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var clearUsage: Bool?
        public var paymentBehavior: StripeContracts7.SubscriptionItems.Request.Delete.PaymentBehavior?
        public var prorationBehavior: StripeContracts7.SubscriptionItems.Request.Delete.ProrationBehavior?
        public var prorationDate: Int64?

        public init(
            clearUsage: Bool? = nil,
            paymentBehavior: StripeContracts7.SubscriptionItems.Request.Delete.PaymentBehavior? = nil,
            prorationBehavior: StripeContracts7.SubscriptionItems.Request.Delete.ProrationBehavior? = nil,
            prorationDate: Int64? = nil
        ) {
            self.clearUsage = clearUsage
            self.paymentBehavior = paymentBehavior
            self.prorationBehavior = prorationBehavior
            self.prorationDate = prorationDate
        }
    }
}

extension StripeContracts7.SubscriptionItems {
    public enum Reply {}
}

extension StripeContracts7.SubscriptionItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.SubscriptionItem]
        public var hasMore: Bool
        public let object: StripeContracts7.SubscriptionItems.Reply.List.Object
        public var url: String

        public init(data: [Stripe.SubscriptionItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.SubscriptionItem], hasMore: Bool, object: StripeContracts7.SubscriptionItems.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts7.SubscriptionItems.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionItems.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts7.SubscriptionItems.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.SubscriptionItems.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request.Create.PaymentBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionItems.Request.Create.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionItems.Request.Create.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SubscriptionItems.Request.Create.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionItems.Request.Create.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.SubscriptionItems.Request.Create.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.SubscriptionItems.Request.Create.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request.Create.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.SubscriptionItems.Request.Create.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionItems.Request.Create {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var usageGte: Int64

        public init(usageGte: Int64) {
            self.usageGte = usageGte
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request.Create {
    @Form(keys: .snake)
    public struct CurrentTrial: Hashable, Sendable, Form.Coded {
        public var trialOffer: String

        public init(trialOffer: String) {
            self.trialOffer = trialOffer
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request.Create {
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

extension StripeContracts7.SubscriptionItems.Request.Create {
    public enum PaymentBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case allowIncomplete = "allow_incomplete"
        case defaultIncomplete = "default_incomplete"
        case errorIfIncomplete = "error_if_incomplete"
        case pendingIfIncomplete = "pending_if_incomplete"
    }
}

extension StripeContracts7.SubscriptionItems.Request.Create {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var recurring: StripeContracts7.SubscriptionItems.Request.Create.PriceData.Recurring
        public var taxBehavior: StripeContracts7.SubscriptionItems.Request.Create.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            recurring: StripeContracts7.SubscriptionItems.Request.Create.PriceData.Recurring,
            taxBehavior: StripeContracts7.SubscriptionItems.Request.Create.PriceData.TaxBehavior? = nil,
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

extension StripeContracts7.SubscriptionItems.Request.Create {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts7.SubscriptionItems.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.SubscriptionItems.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request.Update.PaymentBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionItems.Request.Update.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionItems.Request.Update.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SubscriptionItems.Request.Update.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionItems.Request.Update.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.SubscriptionItems.Request.Update.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.SubscriptionItems.Request.Update.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request.Update.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.SubscriptionItems.Request.Update.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionItems.Request.Update {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var usageGte: Int64

        public init(usageGte: Int64) {
            self.usageGte = usageGte
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request.Update {
    @Form(keys: .snake)
    public struct CurrentTrial: Hashable, Sendable, Form.Coded {
        public var trialOffer: String

        public init(trialOffer: String) {
            self.trialOffer = trialOffer
        }
    }
}

extension StripeContracts7.SubscriptionItems.Request.Update {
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

extension StripeContracts7.SubscriptionItems.Request.Update {
    public enum PaymentBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case allowIncomplete = "allow_incomplete"
        case defaultIncomplete = "default_incomplete"
        case errorIfIncomplete = "error_if_incomplete"
        case pendingIfIncomplete = "pending_if_incomplete"
    }
}

extension StripeContracts7.SubscriptionItems.Request.Update {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var recurring: StripeContracts7.SubscriptionItems.Request.Update.PriceData.Recurring
        public var taxBehavior: StripeContracts7.SubscriptionItems.Request.Update.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            recurring: StripeContracts7.SubscriptionItems.Request.Update.PriceData.Recurring,
            taxBehavior: StripeContracts7.SubscriptionItems.Request.Update.PriceData.TaxBehavior? = nil,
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

extension StripeContracts7.SubscriptionItems.Request.Update {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts7.SubscriptionItems.Request.Delete.PaymentBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionItems.Request.Delete.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionItems.Request.Delete {
    public enum PaymentBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case allowIncomplete = "allow_incomplete"
        case defaultIncomplete = "default_incomplete"
        case errorIfIncomplete = "error_if_incomplete"
        case pendingIfIncomplete = "pending_if_incomplete"
    }
}

extension StripeContracts7.SubscriptionItems.Request.Delete {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}
