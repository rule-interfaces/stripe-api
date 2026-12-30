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

extension StripeContracts3.BillingPortal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts3.BillingPortal.Configurations.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.BillingPortal.Configurations.Reply.List
            func create(
                _ headers: StripeContracts3.BillingPortal.Configurations.Request.CreateHeaders,
                _ request: StripeContracts3.BillingPortal.Configurations.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.BillingPortalConfiguration
            func get(configuration: String, _ query: StripeContracts3.BillingPortal.Configurations.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.BillingPortalConfiguration
            func update(
                configuration: String,
                _ headers: StripeContracts3.BillingPortal.Configurations.Request.UpdateHeaders,
                _ request: StripeContracts3.BillingPortal.Configurations.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.BillingPortalConfiguration
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations: HTTP.Interface {}

extension StripeContracts3.BillingPortal.Configurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing_portal/configurations"
        HTTP.Query.form(StripeContracts3.BillingPortal.Configurations.Request.ListQuery.self)
    }
}

extension StripeContracts3.BillingPortal.Configurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing_portal/configurations"
        HTTP.Header.record(StripeContracts3.BillingPortal.Configurations.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.BillingPortal.Configurations.Request.Create.self)
    }
}

extension StripeContracts3.BillingPortal.Configurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing_portal/configurations"
        \.configuration
        HTTP.Query.form(StripeContracts3.BillingPortal.Configurations.Request.GetQuery.self)
    }
}

extension StripeContracts3.BillingPortal.Configurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing_portal/configurations"
        \.configuration
        HTTP.Header.record(StripeContracts3.BillingPortal.Configurations.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.BillingPortal.Configurations.Request.Update.self)
    }
}

extension StripeContracts3.BillingPortal.Configurations {
    public enum Request {}
}

extension StripeContracts3.BillingPortal.Configurations.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var endingBefore: String?
        public var expand: [String]?
        public var isDefault: Bool?
        public var limit: Int64?
        public var startingAfter: String?

        public init(active: Bool? = nil, endingBefore: String? = nil, expand: [String]? = nil, isDefault: Bool? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.active = active
            self.endingBefore = endingBefore
            self.expand = expand
            self.isDefault = isDefault
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var features: StripeContracts3.BillingPortal.Configurations.Request.Create.Features
        public var businessProfile: StripeContracts3.BillingPortal.Configurations.Request.Create.BusinessProfile?
        public var defaultReturnUrl: Stripe.Change<String>?
        public var expand: [String]?
        public var loginPage: StripeContracts3.BillingPortal.Configurations.Request.Create.LoginPage?
        public var metadata: [String: String]?
        public var name: Stripe.Change<String>?

        public init(
            features: StripeContracts3.BillingPortal.Configurations.Request.Create.Features,
            businessProfile: StripeContracts3.BillingPortal.Configurations.Request.Create.BusinessProfile? = nil,
            defaultReturnUrl: Stripe.Change<String>? = nil,
            expand: [String]? = nil,
            loginPage: StripeContracts3.BillingPortal.Configurations.Request.Create.LoginPage? = nil,
            metadata: [String: String]? = nil,
            name: Stripe.Change<String>? = nil
        ) {
            self.features = features
            self.businessProfile = businessProfile
            self.defaultReturnUrl = defaultReturnUrl
            self.expand = expand
            self.loginPage = loginPage
            self.metadata = metadata
            self.name = name
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var businessProfile: StripeContracts3.BillingPortal.Configurations.Request.Update.BusinessProfile?
        public var defaultReturnUrl: Stripe.Change<String>?
        public var expand: [String]?
        public var features: StripeContracts3.BillingPortal.Configurations.Request.Update.Features?
        public var loginPage: StripeContracts3.BillingPortal.Configurations.Request.Update.LoginPage?
        public var metadata: Stripe.Change<[String: String]>?
        public var name: Stripe.Change<String>?

        public init(
            active: Bool? = nil,
            businessProfile: StripeContracts3.BillingPortal.Configurations.Request.Update.BusinessProfile? = nil,
            defaultReturnUrl: Stripe.Change<String>? = nil,
            expand: [String]? = nil,
            features: StripeContracts3.BillingPortal.Configurations.Request.Update.Features? = nil,
            loginPage: StripeContracts3.BillingPortal.Configurations.Request.Update.LoginPage? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            name: Stripe.Change<String>? = nil
        ) {
            self.active = active
            self.businessProfile = businessProfile
            self.defaultReturnUrl = defaultReturnUrl
            self.expand = expand
            self.features = features
            self.loginPage = loginPage
            self.metadata = metadata
            self.name = name
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations {
    public enum Reply {}
}

extension StripeContracts3.BillingPortal.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.BillingPortalConfiguration]
        public var hasMore: Bool
        public let object: StripeContracts3.BillingPortal.Configurations.Reply.List.Object
        public var url: String

        public init(data: [Stripe.BillingPortalConfiguration], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.BillingPortalConfiguration], hasMore: Bool, object: StripeContracts3.BillingPortal.Configurations.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.BillingPortal.Configurations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.CustomerUpdate.AllowedUpdates {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.CustomerUpdate {
    public enum AllowedUpdates: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case address
        case email
        case name
        case phone
        case shipping
        case taxId = "tax_id"
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.CancellationReason.Options {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.CancellationReason {
    public enum Options: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customerService = "customer_service"
        case lowQuality = "low_quality"
        case missingFeatures = "missing_features"
        case other
        case switchedService = "switched_service"
        case tooComplex = "too_complex"
        case tooExpensive = "too_expensive"
        case unused
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.Mode {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel {
    @Form(keys: .snake)
    public struct CancellationReason: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var options: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.CancellationReason.Options]>
        public var feedbackOptions: Stripe.Change<[String]>?

        public init(
            enabled: Bool,
            options: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.CancellationReason.Options]>,
            feedbackOptions: Stripe.Change<[String]>? = nil
        ) {
            self.enabled = enabled
            self.options = options
            self.feedbackOptions = feedbackOptions
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case atPeriodEnd = "at_period_end"
        case immediately
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration.IntervalOptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration.IntervalOptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration {
    @Form(keys: .snake)
    public struct IntervalOptions: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration.IntervalOptions.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration.IntervalOptions.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case indefinite
        case intervalOptions = "interval_options"
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration.TypeValue
        public var intervalOptions: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration.IntervalOptions]>?

        public init(
            type: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration.TypeValue,
            intervalOptions: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration.IntervalOptions]>? = nil
        ) {
            self.type = type
            self.intervalOptions = intervalOptions
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.DefaultAllowedUpdates {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.Products {
    @Form(keys: .snake)
    public struct AdjustableQuantity: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var maximum: Int64?
        public var minimum: Int64?

        public init(enabled: Bool, maximum: Int64? = nil, minimum: Int64? = nil) {
            self.enabled = enabled
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case decreasingItemAmount = "decreasing_item_amount"
        case shorteningInterval = "shortening_interval"
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ScheduleAtPeriodEnd {
    @Form(keys: .snake)
    public struct Conditions: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions.TypeValue

        public init(type: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.TrialUpdateBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case now
        case unchanged
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate {
    public enum DefaultAllowedUpdates: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case price
        case promotionCode = "promotion_code"
        case quantity
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate {
    @Form(keys: .snake)
    public struct Products: Hashable, Sendable, Form.Coded {
        public var prices: [String]
        public var product: String
        public var adjustableQuantity: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.Products.AdjustableQuantity?

        public init(
            prices: [String],
            product: String,
            adjustableQuantity: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.Products.AdjustableQuantity? = nil
        ) {
            self.prices = prices
            self.product = product
            self.adjustableQuantity = adjustableQuantity
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate {
    @Form(keys: .snake)
    public struct ScheduleAtPeriodEnd: Hashable, Sendable, Form.Coded {
        public var conditions: [StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions]?

        public init(conditions: [StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions]? = nil) {
            self.conditions = conditions
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate {
    public enum TrialUpdateBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case continueTrial = "continue_trial"
        case endTrial = "end_trial"
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features {
    @Form(keys: .snake)
    public struct BrowserBinding: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features {
    @Form(keys: .snake)
    public struct CustomerUpdate: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var allowedUpdates: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Create.Features.CustomerUpdate.AllowedUpdates]>?

        public init(enabled: Bool, allowedUpdates: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Create.Features.CustomerUpdate.AllowedUpdates]>? = nil) {
            self.enabled = enabled
            self.allowedUpdates = allowedUpdates
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features {
    @Form(keys: .snake)
    public struct InvoiceHistory: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features {
    @Form(keys: .snake)
    public struct PaymentMethodUpdate: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var paymentMethodConfiguration: Stripe.Change<String>?

        public init(enabled: Bool, paymentMethodConfiguration: Stripe.Change<String>? = nil) {
            self.enabled = enabled
            self.paymentMethodConfiguration = paymentMethodConfiguration
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features {
    @Form(keys: .snake)
    public struct SubscriptionCancel: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var cancellationReason: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.CancellationReason?
        public var mode: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.Mode?
        public var prorationBehavior: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.ProrationBehavior?

        public init(
            enabled: Bool,
            cancellationReason: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.CancellationReason? = nil,
            mode: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.Mode? = nil,
            prorationBehavior: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel.ProrationBehavior? = nil
        ) {
            self.enabled = enabled
            self.cancellationReason = cancellationReason
            self.mode = mode
            self.prorationBehavior = prorationBehavior
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features {
    @Form(keys: .snake)
    public struct SubscriptionPause: Hashable, Sendable, Form.Coded {
        public var duration: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration?
        public var enabled: Bool?

        public init(duration: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause.Duration? = nil, enabled: Bool? = nil) {
            self.duration = duration
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create.Features {
    @Form(keys: .snake)
    public struct SubscriptionUpdate: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var billingCycleAnchor: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.BillingCycleAnchor?
        public var defaultAllowedUpdates: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.DefaultAllowedUpdates]>?
        public var products: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.Products]>?
        public var prorationBehavior: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ProrationBehavior?
        public var scheduleAtPeriodEnd: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ScheduleAtPeriodEnd?
        public var trialUpdateBehavior: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.TrialUpdateBehavior?

        public init(
            enabled: Bool,
            billingCycleAnchor: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.BillingCycleAnchor? = nil,
            defaultAllowedUpdates: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.DefaultAllowedUpdates]>? = nil,
            products: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.Products]>? = nil,
            prorationBehavior: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ProrationBehavior? = nil,
            scheduleAtPeriodEnd: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.ScheduleAtPeriodEnd? = nil,
            trialUpdateBehavior: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate.TrialUpdateBehavior? = nil
        ) {
            self.enabled = enabled
            self.billingCycleAnchor = billingCycleAnchor
            self.defaultAllowedUpdates = defaultAllowedUpdates
            self.products = products
            self.prorationBehavior = prorationBehavior
            self.scheduleAtPeriodEnd = scheduleAtPeriodEnd
            self.trialUpdateBehavior = trialUpdateBehavior
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct BusinessProfile: Hashable, Sendable, Form.Coded {
        public var headline: Stripe.Change<String>?
        public var privacyPolicyUrl: String?
        public var termsOfServiceUrl: String?

        public init(headline: Stripe.Change<String>? = nil, privacyPolicyUrl: String? = nil, termsOfServiceUrl: String? = nil) {
            self.headline = headline
            self.privacyPolicyUrl = privacyPolicyUrl
            self.termsOfServiceUrl = termsOfServiceUrl
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var browserBinding: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.BrowserBinding?
        public var customerUpdate: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.CustomerUpdate?
        public var invoiceHistory: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.InvoiceHistory?
        public var paymentMethodUpdate: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.PaymentMethodUpdate?
        public var subscriptionCancel: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel?
        public var subscriptionPause: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause?
        public var subscriptionUpdate: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate?

        public init(
            browserBinding: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.BrowserBinding? = nil,
            customerUpdate: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.CustomerUpdate? = nil,
            invoiceHistory: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.InvoiceHistory? = nil,
            paymentMethodUpdate: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.PaymentMethodUpdate? = nil,
            subscriptionCancel: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionCancel? = nil,
            subscriptionPause: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionPause? = nil,
            subscriptionUpdate: StripeContracts3.BillingPortal.Configurations.Request.Create.Features.SubscriptionUpdate? = nil
        ) {
            self.browserBinding = browserBinding
            self.customerUpdate = customerUpdate
            self.invoiceHistory = invoiceHistory
            self.paymentMethodUpdate = paymentMethodUpdate
            self.subscriptionCancel = subscriptionCancel
            self.subscriptionPause = subscriptionPause
            self.subscriptionUpdate = subscriptionUpdate
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Create {
    @Form(keys: .snake)
    public struct LoginPage: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.BillingPortal.Configurations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.CustomerUpdate.AllowedUpdates {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.CustomerUpdate {
    public enum AllowedUpdates: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case address
        case email
        case name
        case phone
        case shipping
        case taxId = "tax_id"
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.CancellationReason.Options {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.CancellationReason {
    public enum Options: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customerService = "customer_service"
        case lowQuality = "low_quality"
        case missingFeatures = "missing_features"
        case other
        case switchedService = "switched_service"
        case tooComplex = "too_complex"
        case tooExpensive = "too_expensive"
        case unused
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.Mode {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel {
    @Form(keys: .snake)
    public struct CancellationReason: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var feedbackOptions: Stripe.Change<[String]>?
        public var options: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.CancellationReason.Options]>?

        public init(
            enabled: Bool,
            feedbackOptions: Stripe.Change<[String]>? = nil,
            options: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.CancellationReason.Options]>? = nil
        ) {
            self.enabled = enabled
            self.feedbackOptions = feedbackOptions
            self.options = options
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case atPeriodEnd = "at_period_end"
        case immediately
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration.IntervalOptions.Interval {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration.IntervalOptions {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration {
    @Form(keys: .snake)
    public struct IntervalOptions: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration.IntervalOptions.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration.IntervalOptions.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case indefinite
        case intervalOptions = "interval_options"
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration.TypeValue
        public var intervalOptions: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration.IntervalOptions]>?

        public init(
            type: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration.TypeValue,
            intervalOptions: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration.IntervalOptions]>? = nil
        ) {
            self.type = type
            self.intervalOptions = intervalOptions
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.DefaultAllowedUpdates {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.Products {
    @Form(keys: .snake)
    public struct AdjustableQuantity: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var maximum: Int64?
        public var minimum: Int64?

        public init(enabled: Bool, maximum: Int64? = nil, minimum: Int64? = nil) {
            self.enabled = enabled
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case decreasingItemAmount = "decreasing_item_amount"
        case shorteningInterval = "shortening_interval"
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ScheduleAtPeriodEnd {
    @Form(keys: .snake)
    public struct Conditions: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions.TypeValue

        public init(type: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.TrialUpdateBehavior {
    public var description: String { rawValue }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case now
        case unchanged
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate {
    public enum DefaultAllowedUpdates: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case price
        case promotionCode = "promotion_code"
        case quantity
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate {
    @Form(keys: .snake)
    public struct Products: Hashable, Sendable, Form.Coded {
        public var prices: [String]
        public var product: String
        public var adjustableQuantity: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.Products.AdjustableQuantity?

        public init(
            prices: [String],
            product: String,
            adjustableQuantity: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.Products.AdjustableQuantity? = nil
        ) {
            self.prices = prices
            self.product = product
            self.adjustableQuantity = adjustableQuantity
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate {
    @Form(keys: .snake)
    public struct ScheduleAtPeriodEnd: Hashable, Sendable, Form.Coded {
        public var conditions: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions]>?

        public init(conditions: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ScheduleAtPeriodEnd.Conditions]>? = nil) {
            self.conditions = conditions
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate {
    public enum TrialUpdateBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case continueTrial = "continue_trial"
        case endTrial = "end_trial"
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features {
    @Form(keys: .snake)
    public struct BrowserBinding: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features {
    @Form(keys: .snake)
    public struct CustomerUpdate: Hashable, Sendable, Form.Coded {
        public var allowedUpdates: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.CustomerUpdate.AllowedUpdates]>?
        public var enabled: Bool?

        public init(allowedUpdates: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.CustomerUpdate.AllowedUpdates]>? = nil, enabled: Bool? = nil) {
            self.allowedUpdates = allowedUpdates
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features {
    @Form(keys: .snake)
    public struct InvoiceHistory: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features {
    @Form(keys: .snake)
    public struct PaymentMethodUpdate: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var paymentMethodConfiguration: Stripe.Change<String>?

        public init(enabled: Bool, paymentMethodConfiguration: Stripe.Change<String>? = nil) {
            self.enabled = enabled
            self.paymentMethodConfiguration = paymentMethodConfiguration
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features {
    @Form(keys: .snake)
    public struct SubscriptionCancel: Hashable, Sendable, Form.Coded {
        public var cancellationReason: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.CancellationReason?
        public var enabled: Bool?
        public var mode: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.Mode?
        public var prorationBehavior: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.ProrationBehavior?

        public init(
            cancellationReason: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.CancellationReason? = nil,
            enabled: Bool? = nil,
            mode: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.Mode? = nil,
            prorationBehavior: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel.ProrationBehavior? = nil
        ) {
            self.cancellationReason = cancellationReason
            self.enabled = enabled
            self.mode = mode
            self.prorationBehavior = prorationBehavior
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features {
    @Form(keys: .snake)
    public struct SubscriptionPause: Hashable, Sendable, Form.Coded {
        public var duration: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration?
        public var enabled: Bool?

        public init(duration: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause.Duration? = nil, enabled: Bool? = nil) {
            self.duration = duration
            self.enabled = enabled
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update.Features {
    @Form(keys: .snake)
    public struct SubscriptionUpdate: Hashable, Sendable, Form.Coded {
        public var billingCycleAnchor: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.BillingCycleAnchor?
        public var defaultAllowedUpdates: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.DefaultAllowedUpdates]>?
        public var enabled: Bool?
        public var products: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.Products]>?
        public var prorationBehavior: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ProrationBehavior?
        public var scheduleAtPeriodEnd: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ScheduleAtPeriodEnd?
        public var trialUpdateBehavior: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.TrialUpdateBehavior?

        public init(
            billingCycleAnchor: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.BillingCycleAnchor? = nil,
            defaultAllowedUpdates: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.DefaultAllowedUpdates]>? = nil,
            enabled: Bool? = nil,
            products: Stripe.Change<[StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.Products]>? = nil,
            prorationBehavior: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ProrationBehavior? = nil,
            scheduleAtPeriodEnd: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.ScheduleAtPeriodEnd? = nil,
            trialUpdateBehavior: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate.TrialUpdateBehavior? = nil
        ) {
            self.billingCycleAnchor = billingCycleAnchor
            self.defaultAllowedUpdates = defaultAllowedUpdates
            self.enabled = enabled
            self.products = products
            self.prorationBehavior = prorationBehavior
            self.scheduleAtPeriodEnd = scheduleAtPeriodEnd
            self.trialUpdateBehavior = trialUpdateBehavior
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct BusinessProfile: Hashable, Sendable, Form.Coded {
        public var headline: Stripe.Change<String>?
        public var privacyPolicyUrl: Stripe.Change<String>?
        public var termsOfServiceUrl: Stripe.Change<String>?

        public init(headline: Stripe.Change<String>? = nil, privacyPolicyUrl: Stripe.Change<String>? = nil, termsOfServiceUrl: Stripe.Change<String>? = nil) {
            self.headline = headline
            self.privacyPolicyUrl = privacyPolicyUrl
            self.termsOfServiceUrl = termsOfServiceUrl
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct Features: Hashable, Sendable, Form.Coded {
        public var browserBinding: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.BrowserBinding?
        public var customerUpdate: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.CustomerUpdate?
        public var invoiceHistory: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.InvoiceHistory?
        public var paymentMethodUpdate: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.PaymentMethodUpdate?
        public var subscriptionCancel: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel?
        public var subscriptionPause: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause?
        public var subscriptionUpdate: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate?

        public init(
            browserBinding: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.BrowserBinding? = nil,
            customerUpdate: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.CustomerUpdate? = nil,
            invoiceHistory: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.InvoiceHistory? = nil,
            paymentMethodUpdate: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.PaymentMethodUpdate? = nil,
            subscriptionCancel: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionCancel? = nil,
            subscriptionPause: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionPause? = nil,
            subscriptionUpdate: StripeContracts3.BillingPortal.Configurations.Request.Update.Features.SubscriptionUpdate? = nil
        ) {
            self.browserBinding = browserBinding
            self.customerUpdate = customerUpdate
            self.invoiceHistory = invoiceHistory
            self.paymentMethodUpdate = paymentMethodUpdate
            self.subscriptionCancel = subscriptionCancel
            self.subscriptionPause = subscriptionPause
            self.subscriptionUpdate = subscriptionUpdate
        }
    }
}

extension StripeContracts3.BillingPortal.Configurations.Request.Update {
    @Form(keys: .snake)
    public struct LoginPage: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
