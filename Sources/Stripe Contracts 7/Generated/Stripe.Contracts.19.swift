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

extension StripeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var search: StripeContracts7.Subscriptions.Search { get }
            var discount: StripeContracts7.Subscriptions.Discount { get }
            func list(_ query: StripeContracts7.Subscriptions.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts7.Subscriptions.Reply.List
            func create(_ headers: StripeContracts7.Subscriptions.Request.CreateHeaders, _ request: StripeContracts7.Subscriptions.Request.Create) async throws(Stripe.Failure) -> Stripe.Subscription
            func migrate(
                subscription: String,
                _ headers: StripeContracts7.Subscriptions.Request.MigrateHeaders,
                _ request: StripeContracts7.Subscriptions.Request.Migrate
            ) async throws(Stripe.Failure) -> Stripe.Subscription
            func pause(
                subscription: String,
                _ headers: StripeContracts7.Subscriptions.Request.PauseHeaders,
                _ request: StripeContracts7.Subscriptions.Request.Pause
            ) async throws(Stripe.Failure) -> Stripe.Subscription
            func resume(
                subscription: String,
                _ headers: StripeContracts7.Subscriptions.Request.ResumeHeaders,
                _ request: StripeContracts7.Subscriptions.Request.Resume
            ) async throws(Stripe.Failure) -> Stripe.Subscription
            func get(subscription: String, _ query: StripeContracts7.Subscriptions.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Subscription
            func update(
                subscription: String,
                _ headers: StripeContracts7.Subscriptions.Request.UpdateHeaders,
                _ request: StripeContracts7.Subscriptions.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.Subscription
            func delete(subscription: String, _ request: StripeContracts7.Subscriptions.Request.Delete) async throws(Stripe.Failure) -> Stripe.Subscription
        }
    }
}

extension StripeContracts7.Subscriptions: HTTP.Interface {}

extension StripeContracts7.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/subscriptions"
        HTTP.Query.form(StripeContracts7.Subscriptions.Request.ListQuery.self)
    }
}

extension StripeContracts7.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/subscriptions"
        HTTP.Header.record(StripeContracts7.Subscriptions.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts7.Subscriptions.Request.Create.self)
    }
}

extension StripeContracts7.Subscriptions.Migrate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/subscriptions"
        \.subscription
        "migrate"
        HTTP.Header.record(StripeContracts7.Subscriptions.Request.MigrateHeaders.self)
        HTTP.Body.form(StripeContracts7.Subscriptions.Request.Migrate.self)
    }
}

extension StripeContracts7.Subscriptions.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/subscriptions"
        \.subscription
        "pause"
        HTTP.Header.record(StripeContracts7.Subscriptions.Request.PauseHeaders.self)
        HTTP.Body.form(StripeContracts7.Subscriptions.Request.Pause.self)
    }
}

extension StripeContracts7.Subscriptions.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/subscriptions"
        \.subscription
        "resume"
        HTTP.Header.record(StripeContracts7.Subscriptions.Request.ResumeHeaders.self)
        HTTP.Body.form(StripeContracts7.Subscriptions.Request.Resume.self)
    }
}

extension StripeContracts7.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/subscriptions/search")
        "v1/subscriptions"
        \.subscription
        HTTP.Query.form(StripeContracts7.Subscriptions.Request.GetQuery.self)
    }
}

extension StripeContracts7.Subscriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/subscriptions"
        \.subscription
        HTTP.Header.record(StripeContracts7.Subscriptions.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts7.Subscriptions.Request.Update.self)
    }
}

extension StripeContracts7.Subscriptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/subscriptions"
        \.subscription
        HTTP.Body.form(StripeContracts7.Subscriptions.Request.Delete.self)
    }
}

extension StripeContracts7.Subscriptions {
    public enum Request {}
}

extension StripeContracts7.Subscriptions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var automaticTax: StripeContracts7.Subscriptions.Request.ListQuery.AutomaticTax?
        public var collectionMethod: StripeContracts7.Subscriptions.Request.ListQuery.CollectionMethod?
        public var created: StripeContracts7.Subscriptions.Request.ListQuery.Created?
        public var currentPeriodEnd: StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodEnd?
        public var currentPeriodStart: StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodStart?
        public var customer: String?
        public var customerAccount: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var price: String?
        public var startingAfter: String?
        public var status: StripeContracts7.Subscriptions.Request.ListQuery.Status?
        public var testClock: String?

        public init(
            automaticTax: StripeContracts7.Subscriptions.Request.ListQuery.AutomaticTax? = nil,
            collectionMethod: StripeContracts7.Subscriptions.Request.ListQuery.CollectionMethod? = nil,
            created: StripeContracts7.Subscriptions.Request.ListQuery.Created? = nil,
            currentPeriodEnd: StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodEnd? = nil,
            currentPeriodStart: StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodStart? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            price: String? = nil,
            startingAfter: String? = nil,
            status: StripeContracts7.Subscriptions.Request.ListQuery.Status? = nil,
            testClock: String? = nil
        ) {
            self.automaticTax = automaticTax
            self.collectionMethod = collectionMethod
            self.created = created
            self.currentPeriodEnd = currentPeriodEnd
            self.currentPeriodStart = currentPeriodStart
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.price = price
            self.startingAfter = startingAfter
            self.status = status
            self.testClock = testClock
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var addInvoiceItems: [StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems]?
        public var applicationFeePercent: Stripe.Change<Double>?
        public var automaticTax: StripeContracts7.Subscriptions.Request.Create.AutomaticTax?
        public var backdateStartDate: Int64?
        public var billingCycleAnchor: Int64?
        public var billingCycleAnchorConfig: StripeContracts7.Subscriptions.Request.Create.BillingCycleAnchorConfig?
        public var billingMode: StripeContracts7.Subscriptions.Request.Create.BillingMode?
        public var billingSchedules: [StripeContracts7.Subscriptions.Request.Create.BillingSchedules]?
        public var billingThresholds: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.BillingThresholds>?
        public var cancelAt: StripeContracts7.Subscriptions.Request.Create.CancelAt?
        public var cancelAtPeriodEnd: Bool?
        public var collectionMethod: StripeContracts7.Subscriptions.Request.Create.CollectionMethod?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customer: String?
        public var customerAccount: String?
        public var daysUntilDue: Int64?
        public var defaultPaymentMethod: String?
        public var defaultSource: String?
        public var defaultTaxRates: Stripe.Change<[String]>?
        public var description: String?
        public var discounts: Stripe.Change<[StripeContracts7.Subscriptions.Request.Create.Discounts]>?
        public var expand: [String]?
        public var invoiceSettings: StripeContracts7.Subscriptions.Request.Create.InvoiceSettings?
        public var items: [StripeContracts7.Subscriptions.Request.Create.Items]?
        public var metadata: Stripe.Change<[String: String]>?
        public var offSession: Bool?
        public var onBehalfOf: Stripe.Change<String>?
        public var paymentBehavior: StripeContracts7.Subscriptions.Request.Create.PaymentBehavior?
        public var paymentSettings: StripeContracts7.Subscriptions.Request.Create.PaymentSettings?
        public var pendingInvoiceItemInterval: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PendingInvoiceItemInterval>?
        public var prorationBehavior: StripeContracts7.Subscriptions.Request.Create.ProrationBehavior?
        public var transferData: StripeContracts7.Subscriptions.Request.Create.TransferData?
        public var trialEnd: StripeContracts7.Subscriptions.Request.Create.TrialEnd?
        public var trialFromPlan: Bool?
        public var trialPeriodDays: Int64?
        public var trialSettings: StripeContracts7.Subscriptions.Request.Create.TrialSettings?

        @inline(never)
        public init(
            addInvoiceItems: [StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems]? = nil,
            applicationFeePercent: Stripe.Change<Double>? = nil,
            automaticTax: StripeContracts7.Subscriptions.Request.Create.AutomaticTax? = nil,
            backdateStartDate: Int64? = nil,
            billingCycleAnchor: Int64? = nil,
            billingCycleAnchorConfig: StripeContracts7.Subscriptions.Request.Create.BillingCycleAnchorConfig? = nil,
            billingMode: StripeContracts7.Subscriptions.Request.Create.BillingMode? = nil,
            billingSchedules: [StripeContracts7.Subscriptions.Request.Create.BillingSchedules]? = nil,
            billingThresholds: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.BillingThresholds>? = nil,
            cancelAt: StripeContracts7.Subscriptions.Request.Create.CancelAt? = nil,
            cancelAtPeriodEnd: Bool? = nil,
            collectionMethod: StripeContracts7.Subscriptions.Request.Create.CollectionMethod? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            daysUntilDue: Int64? = nil,
            defaultPaymentMethod: String? = nil,
            defaultSource: String? = nil,
            defaultTaxRates: Stripe.Change<[String]>? = nil,
            description: String? = nil,
            discounts: Stripe.Change<[StripeContracts7.Subscriptions.Request.Create.Discounts]>? = nil,
            expand: [String]? = nil,
            invoiceSettings: StripeContracts7.Subscriptions.Request.Create.InvoiceSettings? = nil,
            items: [StripeContracts7.Subscriptions.Request.Create.Items]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            offSession: Bool? = nil,
            onBehalfOf: Stripe.Change<String>? = nil,
            paymentBehavior: StripeContracts7.Subscriptions.Request.Create.PaymentBehavior? = nil,
            paymentSettings: StripeContracts7.Subscriptions.Request.Create.PaymentSettings? = nil,
            pendingInvoiceItemInterval: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PendingInvoiceItemInterval>? = nil,
            prorationBehavior: StripeContracts7.Subscriptions.Request.Create.ProrationBehavior? = nil,
            transferData: StripeContracts7.Subscriptions.Request.Create.TransferData? = nil,
            trialEnd: StripeContracts7.Subscriptions.Request.Create.TrialEnd? = nil,
            trialFromPlan: Bool? = nil,
            trialPeriodDays: Int64? = nil,
            trialSettings: StripeContracts7.Subscriptions.Request.Create.TrialSettings? = nil
        ) {
            self.addInvoiceItems = addInvoiceItems
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.backdateStartDate = backdateStartDate
            self.billingCycleAnchor = billingCycleAnchor
            self.billingCycleAnchorConfig = billingCycleAnchorConfig
            self.billingMode = billingMode
            self.billingSchedules = billingSchedules
            self.billingThresholds = billingThresholds
            self.cancelAt = cancelAt
            self.cancelAtPeriodEnd = cancelAtPeriodEnd
            self.collectionMethod = collectionMethod
            self.currency = currency
            self.customer = customer
            self.customerAccount = customerAccount
            self.daysUntilDue = daysUntilDue
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultSource = defaultSource
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.discounts = discounts
            self.expand = expand
            self.invoiceSettings = invoiceSettings
            self.items = items
            self.metadata = metadata
            self.offSession = offSession
            self.onBehalfOf = onBehalfOf
            self.paymentBehavior = paymentBehavior
            self.paymentSettings = paymentSettings
            self.pendingInvoiceItemInterval = pendingInvoiceItemInterval
            self.prorationBehavior = prorationBehavior
            self.transferData = transferData
            self.trialEnd = trialEnd
            self.trialFromPlan = trialFromPlan
            self.trialPeriodDays = trialPeriodDays
            self.trialSettings = trialSettings
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    public struct MigrateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    @Form(keys: .snake)
    public struct Migrate: Hashable, Sendable, Form.Coded {
        public var billingMode: StripeContracts7.Subscriptions.Request.Migrate.BillingMode
        public var expand: [String]?

        public init(billingMode: StripeContracts7.Subscriptions.Request.Migrate.BillingMode, expand: [String]? = nil) {
            self.billingMode = billingMode
            self.expand = expand
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    public struct PauseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    @Form(keys: .snake)
    public struct Pause: Hashable, Sendable, Form.Coded {
        public var billFor: StripeContracts7.Subscriptions.Request.Pause.BillFor?
        public var expand: [String]?
        public var invoicingBehavior: StripeContracts7.Subscriptions.Request.Pause.InvoicingBehavior?
        public var type: String?

        public init(
            billFor: StripeContracts7.Subscriptions.Request.Pause.BillFor? = nil,
            expand: [String]? = nil,
            invoicingBehavior: StripeContracts7.Subscriptions.Request.Pause.InvoicingBehavior? = nil,
            type: String? = nil
        ) {
            self.billFor = billFor
            self.expand = expand
            self.invoicingBehavior = invoicingBehavior
            self.type = type
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    public struct ResumeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    @Form(keys: .snake)
    public struct Resume: Hashable, Sendable, Form.Coded {
        public var billingCycleAnchor: StripeContracts7.Subscriptions.Request.Resume.BillingCycleAnchor?
        public var expand: [String]?
        public var paymentBehavior: StripeContracts7.Subscriptions.Request.Resume.PaymentBehavior?
        public var prorationBehavior: StripeContracts7.Subscriptions.Request.Resume.ProrationBehavior?
        public var prorationDate: Int64?

        public init(
            billingCycleAnchor: StripeContracts7.Subscriptions.Request.Resume.BillingCycleAnchor? = nil,
            expand: [String]? = nil,
            paymentBehavior: StripeContracts7.Subscriptions.Request.Resume.PaymentBehavior? = nil,
            prorationBehavior: StripeContracts7.Subscriptions.Request.Resume.ProrationBehavior? = nil,
            prorationDate: Int64? = nil
        ) {
            self.billingCycleAnchor = billingCycleAnchor
            self.expand = expand
            self.paymentBehavior = paymentBehavior
            self.prorationBehavior = prorationBehavior
            self.prorationDate = prorationDate
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var addInvoiceItems: [StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems]?
        public var applicationFeePercent: Stripe.Change<Double>?
        public var automaticTax: StripeContracts7.Subscriptions.Request.Update.AutomaticTax?
        public var billingCycleAnchor: StripeContracts7.Subscriptions.Request.Update.BillingCycleAnchor?
        public var billingSchedules: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.BillingSchedules]>?
        public var billingThresholds: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.BillingThresholds>?
        public var cancelAt: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.CancelAt>?
        public var cancelAtPeriodEnd: Bool?
        public var cancellationDetails: StripeContracts7.Subscriptions.Request.Update.CancellationDetails?
        public var collectionMethod: StripeContracts7.Subscriptions.Request.Update.CollectionMethod?
        public var daysUntilDue: Int64?
        public var defaultPaymentMethod: String?
        public var defaultSource: Stripe.Change<String>?
        public var defaultTaxRates: Stripe.Change<[String]>?
        public var description: Stripe.Change<String>?
        public var discounts: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.Discounts]>?
        public var expand: [String]?
        public var invoiceSettings: StripeContracts7.Subscriptions.Request.Update.InvoiceSettings?
        public var items: [StripeContracts7.Subscriptions.Request.Update.Items]?
        public var metadata: Stripe.Change<[String: String]>?
        public var offSession: Bool?
        public var onBehalfOf: Stripe.Change<String>?
        public var pauseCollection: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PauseCollection>?
        public var paymentBehavior: StripeContracts7.Subscriptions.Request.Update.PaymentBehavior?
        public var paymentSettings: StripeContracts7.Subscriptions.Request.Update.PaymentSettings?
        public var pendingInvoiceItemInterval: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PendingInvoiceItemInterval>?
        public var prorationBehavior: StripeContracts7.Subscriptions.Request.Update.ProrationBehavior?
        public var prorationDate: Int64?
        public var transferData: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.TransferData>?
        public var trialEnd: StripeContracts7.Subscriptions.Request.Update.TrialEnd?
        public var trialFromPlan: Bool?
        public var trialSettings: StripeContracts7.Subscriptions.Request.Update.TrialSettings?

        @inline(never)
        public init(
            addInvoiceItems: [StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems]? = nil,
            applicationFeePercent: Stripe.Change<Double>? = nil,
            automaticTax: StripeContracts7.Subscriptions.Request.Update.AutomaticTax? = nil,
            billingCycleAnchor: StripeContracts7.Subscriptions.Request.Update.BillingCycleAnchor? = nil,
            billingSchedules: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.BillingSchedules]>? = nil,
            billingThresholds: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.BillingThresholds>? = nil,
            cancelAt: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.CancelAt>? = nil,
            cancelAtPeriodEnd: Bool? = nil,
            cancellationDetails: StripeContracts7.Subscriptions.Request.Update.CancellationDetails? = nil,
            collectionMethod: StripeContracts7.Subscriptions.Request.Update.CollectionMethod? = nil,
            daysUntilDue: Int64? = nil,
            defaultPaymentMethod: String? = nil,
            defaultSource: Stripe.Change<String>? = nil,
            defaultTaxRates: Stripe.Change<[String]>? = nil,
            description: Stripe.Change<String>? = nil,
            discounts: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.Discounts]>? = nil,
            expand: [String]? = nil,
            invoiceSettings: StripeContracts7.Subscriptions.Request.Update.InvoiceSettings? = nil,
            items: [StripeContracts7.Subscriptions.Request.Update.Items]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            offSession: Bool? = nil,
            onBehalfOf: Stripe.Change<String>? = nil,
            pauseCollection: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PauseCollection>? = nil,
            paymentBehavior: StripeContracts7.Subscriptions.Request.Update.PaymentBehavior? = nil,
            paymentSettings: StripeContracts7.Subscriptions.Request.Update.PaymentSettings? = nil,
            pendingInvoiceItemInterval: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PendingInvoiceItemInterval>? = nil,
            prorationBehavior: StripeContracts7.Subscriptions.Request.Update.ProrationBehavior? = nil,
            prorationDate: Int64? = nil,
            transferData: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.TransferData>? = nil,
            trialEnd: StripeContracts7.Subscriptions.Request.Update.TrialEnd? = nil,
            trialFromPlan: Bool? = nil,
            trialSettings: StripeContracts7.Subscriptions.Request.Update.TrialSettings? = nil
        ) {
            self.addInvoiceItems = addInvoiceItems
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingCycleAnchor = billingCycleAnchor
            self.billingSchedules = billingSchedules
            self.billingThresholds = billingThresholds
            self.cancelAt = cancelAt
            self.cancelAtPeriodEnd = cancelAtPeriodEnd
            self.cancellationDetails = cancellationDetails
            self.collectionMethod = collectionMethod
            self.daysUntilDue = daysUntilDue
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultSource = defaultSource
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.discounts = discounts
            self.expand = expand
            self.invoiceSettings = invoiceSettings
            self.items = items
            self.metadata = metadata
            self.offSession = offSession
            self.onBehalfOf = onBehalfOf
            self.pauseCollection = pauseCollection
            self.paymentBehavior = paymentBehavior
            self.paymentSettings = paymentSettings
            self.pendingInvoiceItemInterval = pendingInvoiceItemInterval
            self.prorationBehavior = prorationBehavior
            self.prorationDate = prorationDate
            self.transferData = transferData
            self.trialEnd = trialEnd
            self.trialFromPlan = trialFromPlan
            self.trialSettings = trialSettings
        }
    }
}

extension StripeContracts7.Subscriptions.Request {
    @Form(keys: .snake)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var cancellationDetails: StripeContracts7.Subscriptions.Request.Delete.CancellationDetails?
        public var expand: [String]?
        public var invoiceNow: Bool?
        public var prorate: Bool?

        public init(cancellationDetails: StripeContracts7.Subscriptions.Request.Delete.CancellationDetails? = nil, expand: [String]? = nil, invoiceNow: Bool? = nil, prorate: Bool? = nil) {
            self.cancellationDetails = cancellationDetails
            self.expand = expand
            self.invoiceNow = invoiceNow
            self.prorate = prorate
        }
    }
}

extension StripeContracts7.Subscriptions {
    public enum Reply {}
}

extension StripeContracts7.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Subscription]
        public var hasMore: Bool
        public let object: StripeContracts7.Subscriptions.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Subscription], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Subscription], hasMore: Bool, object: StripeContracts7.Subscriptions.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts7.Subscriptions.Request.ListQuery.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.Subscriptions.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts7.Subscriptions.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.Subscriptions.Request.ListQuery.Created {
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

extension StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodEnd {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodEnd.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodEnd.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodEnd {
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

extension StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodStart {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodStart.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodStart.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodStart {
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

extension StripeContracts7.Subscriptions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension StripeContracts7.Subscriptions.Request.ListQuery {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts7.Subscriptions.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts7.Subscriptions.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts7.Subscriptions.Request.ListQuery {
    public indirect enum CurrentPeriodEnd: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodEnd.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts7.Subscriptions.Request.ListQuery {
    public indirect enum CurrentPeriodStart: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts7.Subscriptions.Request.ListQuery.CurrentPeriodStart.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts7.Subscriptions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case all
        case canceled
        case ended
        case incomplete
        case incompleteExpired = "incomplete_expired"
        case pastDue = "past_due"
        case paused
        case trialing
        case unpaid
    }
}

extension StripeContracts7.Subscriptions.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts7.Subscriptions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Subscriptions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.End.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.End {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minItemPeriodEnd = "min_item_period_end"
        case timestamp
    }
}

extension StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.Start.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.Start {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case maxItemPeriodStart = "max_item_period_start"
        case now
        case timestamp
    }
}

extension StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period {
    @Form(keys: .snake)
    public struct End: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.End.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.End.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period {
    @Form(keys: .snake)
    public struct Start: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.Start.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.Start.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems {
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

extension StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
        public var end: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.End
        public var start: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.Start

        public init(end: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.End, start: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period.Start) {
            self.end = end
            self.start = start
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var taxBehavior: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            taxBehavior: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.PriceData.TaxBehavior? = nil,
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

extension StripeContracts7.Subscriptions.Request.Create.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.Subscriptions.Request.Create.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Create.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts7.Subscriptions.Request.Create.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingMode.Flexible.ProrationDiscounts {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingMode.Flexible {
    public enum ProrationDiscounts: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case included
        case itemized
    }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingMode.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingMode {
    @Form(keys: .snake)
    public struct Flexible: Hashable, Sendable, Form.Coded {
        public var prorationDiscounts: StripeContracts7.Subscriptions.Request.Create.BillingMode.Flexible.ProrationDiscounts?

        public init(prorationDiscounts: StripeContracts7.Subscriptions.Request.Create.BillingMode.Flexible.ProrationDiscounts? = nil) {
            self.prorationDiscounts = prorationDiscounts
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingMode {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case classic
        case flexible
    }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingSchedules.AppliesTo.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingSchedules.AppliesTo {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case price
    }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil.Duration.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil.Duration {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil.Duration.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil.Duration.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case duration
        case timestamp
    }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingSchedules {
    @Form(keys: .snake)
    public struct AppliesTo: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts7.Subscriptions.Request.Create.BillingSchedules.AppliesTo.TypeValue
        public var price: String?

        public init(price: String? = nil) {
            self.price = price
            self.type = .price
        }

        private init(type: StripeContracts7.Subscriptions.Request.Create.BillingSchedules.AppliesTo.TypeValue, price: String?) {
            self.type = type
            self.price = price
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.BillingSchedules {
    @Form(keys: .snake)
    public struct BillUntil: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil.TypeValue
        public var duration: StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil.Duration?
        public var timestamp: Int64?

        public init(
            type: StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil.TypeValue,
            duration: StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil.Duration? = nil,
            timestamp: Int64? = nil
        ) {
            self.type = type
            self.duration = duration
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.CancelAt.Choice {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.CancelAt {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if let value = Stripe.read(StripeContracts7.Subscriptions.Request.Create.CancelAt.Choice.fields, node) { return .choice(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .choice(let value): try StripeContracts7.Subscriptions.Request.Create.CancelAt.Choice.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts7.Subscriptions.Request.Create.CancelAt {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case maxBilledUntil = "max_billed_until"
        case maxPeriodEnd = "max_period_end"
        case minPeriodEnd = "min_period_end"
    }
}

extension StripeContracts7.Subscriptions.Request.Create.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.Subscriptions.Request.Create.InvoiceSettings {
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

extension StripeContracts7.Subscriptions.Request.Create.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Create.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts7.Subscriptions.Request.Create.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.Items.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.Items.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.Subscriptions.Request.Create.Items.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.Items.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.Subscriptions.Request.Create.Items.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.Subscriptions.Request.Create.Items.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.Items.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.Subscriptions.Request.Create.Items {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var usageGte: Int64

        public init(usageGte: Int64) {
            self.usageGte = usageGte
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.Items {
    @Form(keys: .snake)
    public struct CurrentTrial: Hashable, Sendable, Form.Coded {
        public var trialOffer: String

        public init(trialOffer: String) {
            self.trialOffer = trialOffer
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.Items {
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

extension StripeContracts7.Subscriptions.Request.Create.Items {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var recurring: StripeContracts7.Subscriptions.Request.Create.Items.PriceData.Recurring
        public var taxBehavior: StripeContracts7.Subscriptions.Request.Create.Items.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            recurring: StripeContracts7.Subscriptions.Request.Create.Items.PriceData.Recurring,
            taxBehavior: StripeContracts7.Subscriptions.Request.Create.Items.PriceData.TaxBehavior? = nil,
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

extension StripeContracts7.Subscriptions.Request.Create.PaymentBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum TransactionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case personal
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var transactionType: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType?

        public init(transactionType: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType? = nil) {
            self.transactionType = transactionType
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact {
    public enum PreferredLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case de
        case en
        case fr
        case nl
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails {
    @Form(keys: .snake)
    public struct RegisteredAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails {
    public enum RegistrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chEin = "ch_ein"
        case deHrb = "de_hrb"
        case dkCvr = "dk_cvr"
        case esCif = "es_cif"
        case fiTunnus = "fi_tunnus"
        case frSiren = "fr_siren"
        case frSiret = "fr_siret"
        case itRea = "it_rea"
        case nlKvk = "nl_kvk"
        case noOrgNumber = "no_org_number"
        case noPno = "no_pno"
        case seOrgNumber = "se_org_number"
        case sePno = "se_pno"
        case ukCrn = "uk_crn"
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie {
    @Form(keys: .snake)
    public struct CompanyDetails: Hashable, Sendable, Form.Coded {
        public var registeredAddress: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>?
        public var registeredName: String?
        public var registrationNumber: String?
        public var registrationType: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>?
        public var vat: String?

        public init(
            registeredAddress: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>? = nil,
            registeredName: String? = nil,
            registrationNumber: String? = nil,
            registrationType: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>? = nil,
            vat: String? = nil
        ) {
            self.registeredAddress = registeredAddress
            self.registeredName = registeredName
            self.registrationNumber = registrationNumber
            self.registrationType = registrationType
            self.vat = vat
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Blik {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Network {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.MandateOptions.AmountType?
        public var description: String?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.MandateOptions.AmountType? = nil,
            description: String? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case amex
        case cartesBancaires = "cartes_bancaires"
        case diners
        case discover
        case eftposAu = "eftpos_au"
        case girocard
        case interac
        case jcb
        case link
        case mastercard
        case unionpay
        case unknown
        case visa
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card {
    public enum RequestThreeDSecure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case automatic
        case challenge
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer {
    @Form(keys: .snake)
    public struct EuBankTransfer: Hashable, Sendable, Form.Coded {
        public var country: String

        public init(country: String) {
            self.country = country
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance {
    @Form(keys: .snake)
    public struct BankTransfer: Hashable, Sendable, Form.Coded {
        public var euBankTransfer: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer?
        public var type: String?

        public init(euBankTransfer: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer? = nil, type: String? = nil) {
            self.euBankTransfer = euBankTransfer
            self.type = type
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dependantSupport = "dependant_support"
        case government
        case loan
        case mortgage
        case other
        case pension
        case personal
        case retail
        case salary
        case tax
        case utility
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Payto {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var purpose: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose?

        public init(amount: Int64? = nil, purpose: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose? = nil) {
            self.amount = amount
            self.purpose = purpose
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountIncludesIof: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof?
        public var endDate: String?
        public var paymentSchedule: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule?

        public init(
            amount: Int64? = nil,
            amountIncludesIof: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof? = nil,
            endDate: String? = nil,
            paymentSchedule: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule? = nil
        ) {
            self.amount = amount
            self.amountIncludesIof = amountIncludesIof
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType? = nil,
            description: String? = nil,
            endDate: Int64? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters {
    public enum AccountSubcategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var accountSubcategories: [StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]?

        public init(accountSubcategories: [StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]? = nil) {
            self.accountSubcategories = accountSubcategories
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct FinancialConnections: Hashable, Sendable, Form.Coded {
        public var filters: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters?
        public var permissions: [StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]?
        public var prefetch: [StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]?

        public init(
            filters: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters? = nil,
            permissions: [StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]? = nil,
            prefetch: [StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions?
        public var verificationMethod: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod?

        public init(
            mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions? = nil,
            verificationMethod: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Bancontact: Hashable, Sendable, Form.Coded {
        public var preferredLanguage: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage?

        public init(preferredLanguage: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage? = nil) {
            self.preferredLanguage = preferredLanguage
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Billie: Hashable, Sendable, Form.Coded {
        public var companyDetails: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails>?

        public init(companyDetails: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails>? = nil) {
            self.companyDetails = companyDetails
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Blik: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Blik.MandateOptions?

        public init(mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Blik.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.MandateOptions?
        public var network: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Network?
        public var requestThreeDSecure: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure?

        public init(
            mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.MandateOptions? = nil,
            network: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.Network? = nil,
            requestThreeDSecure: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.network = network
            self.requestThreeDSecure = requestThreeDSecure
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CustomerBalance: Hashable, Sendable, Form.Coded {
        public var bankTransfer: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer?
        public var fundingType: String?

        public init(bankTransfer: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer? = nil, fundingType: String? = nil) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions?

        public init(mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var expiresAfterSeconds: Int64?
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions?

        public init(expiresAfterSeconds: Int64? = nil, mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions? = nil) {
            self.expiresAfterSeconds = expiresAfterSeconds
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var financialConnections: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections?
        public var verificationMethod: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod?

        public init(
            financialConnections: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections? = nil,
            verificationMethod: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings.SaveDefaultPaymentMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var acssDebit: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit>?
        public var bancontact: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact>?
        public var billie: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie>?
        public var blik: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Blik>?
        public var card: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card>?
        public var customerBalance: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance>?
        public var konbini: Stripe.Change<[String: String]>?
        public var payto: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Payto>?
        public var pix: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix>?
        public var sepaDebit: Stripe.Change<[String: String]>?
        public var upi: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Upi>?
        public var usBankAccount: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount>?

        @inline(never)
        public init(
            acssDebit: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.AcssDebit>? = nil,
            bancontact: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Bancontact>? = nil,
            billie: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Billie>? = nil,
            blik: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Blik>? = nil,
            card: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Card>? = nil,
            customerBalance: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.CustomerBalance>? = nil,
            konbini: Stripe.Change<[String: String]>? = nil,
            payto: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Payto>? = nil,
            pix: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Pix>? = nil,
            sepaDebit: Stripe.Change<[String: String]>? = nil,
            upi: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.Upi>? = nil,
            usBankAccount: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions.UsBankAccount>? = nil
        ) {
            self.acssDebit = acssDebit
            self.bancontact = bancontact
            self.billie = billie
            self.blik = blik
            self.card = card
            self.customerBalance = customerBalance
            self.konbini = konbini
            self.payto = payto
            self.pix = pix
            self.sepaDebit = sepaDebit
            self.upi = upi
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings {
    public enum PaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case achCreditTransfer = "ach_credit_transfer"
        case achDebit = "ach_debit"
        case acssDebit = "acss_debit"
        case affirm
        case alipay
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case custom
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case jpCreditTransfer = "jp_credit_transfer"
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case link
        case mbWay = "mb_way"
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case satispay
        case sepaCreditTransfer = "sepa_credit_transfer"
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PaymentSettings {
    public enum SaveDefaultPaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case off
        case onSubscription = "on_subscription"
    }
}

extension StripeContracts7.Subscriptions.Request.Create.PendingInvoiceItemInterval.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.PendingInvoiceItemInterval {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.Subscriptions.Request.Create.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.TrialEnd {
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

extension StripeContracts7.Subscriptions.Request.Create.TrialSettings.EndBehavior.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.TrialSettings.EndBehavior.MissingPaymentMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Create.TrialSettings.EndBehavior {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case now
        case unchanged
    }
}

extension StripeContracts7.Subscriptions.Request.Create.TrialSettings.EndBehavior {
    public enum MissingPaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancel
        case createInvoice = "create_invoice"
        case pause
    }
}

extension StripeContracts7.Subscriptions.Request.Create.TrialSettings {
    @Form(keys: .snake)
    public struct EndBehavior: Hashable, Sendable, Form.Coded {
        public var billingCycleAnchor: StripeContracts7.Subscriptions.Request.Create.TrialSettings.EndBehavior.BillingCycleAnchor?
        public var missingPaymentMethod: StripeContracts7.Subscriptions.Request.Create.TrialSettings.EndBehavior.MissingPaymentMethod?

        public init(
            billingCycleAnchor: StripeContracts7.Subscriptions.Request.Create.TrialSettings.EndBehavior.BillingCycleAnchor? = nil,
            missingPaymentMethod: StripeContracts7.Subscriptions.Request.Create.TrialSettings.EndBehavior.MissingPaymentMethod? = nil
        ) {
            self.billingCycleAnchor = billingCycleAnchor
            self.missingPaymentMethod = missingPaymentMethod
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct AddInvoiceItems: Hashable, Sendable, Form.Coded {
        public var discountable: Bool?
        public var discounts: [StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Discounts]?
        public var metadata: [String: String]?
        public var period: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period?
        public var price: String?
        public var priceData: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            discountable: Bool? = nil,
            discounts: [StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Discounts]? = nil,
            metadata: [String: String]? = nil,
            period: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.Period? = nil,
            price: String? = nil,
            priceData: StripeContracts7.Subscriptions.Request.Create.AddInvoiceItems.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.discountable = discountable
            self.discounts = discounts
            self.metadata = metadata
            self.period = period
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts7.Subscriptions.Request.Create.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts7.Subscriptions.Request.Create.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct BillingCycleAnchorConfig: Hashable, Sendable, Form.Coded {
        public var dayOfMonth: Int64
        public var hour: Int64?
        public var minute: Int64?
        public var month: Int64?
        public var second: Int64?

        public init(dayOfMonth: Int64, hour: Int64? = nil, minute: Int64? = nil, month: Int64? = nil, second: Int64? = nil) {
            self.dayOfMonth = dayOfMonth
            self.hour = hour
            self.minute = minute
            self.month = month
            self.second = second
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct BillingMode: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Create.BillingMode.TypeValue
        public var flexible: StripeContracts7.Subscriptions.Request.Create.BillingMode.Flexible?

        public init(type: StripeContracts7.Subscriptions.Request.Create.BillingMode.TypeValue, flexible: StripeContracts7.Subscriptions.Request.Create.BillingMode.Flexible? = nil) {
            self.type = type
            self.flexible = flexible
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct BillingSchedules: Hashable, Sendable, Form.Coded {
        public var billUntil: StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil
        public var appliesTo: [StripeContracts7.Subscriptions.Request.Create.BillingSchedules.AppliesTo]?
        public var key: String?

        public init(
            billUntil: StripeContracts7.Subscriptions.Request.Create.BillingSchedules.BillUntil,
            appliesTo: [StripeContracts7.Subscriptions.Request.Create.BillingSchedules.AppliesTo]? = nil,
            key: String? = nil
        ) {
            self.billUntil = billUntil
            self.appliesTo = appliesTo
            self.key = key
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var amountGte: Int64?
        public var resetBillingCycleAnchor: Bool?

        public init(amountGte: Int64? = nil, resetBillingCycleAnchor: Bool? = nil) {
            self.amountGte = amountGte
            self.resetBillingCycleAnchor = resetBillingCycleAnchor
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    public indirect enum CancelAt: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case choice(StripeContracts7.Subscriptions.Request.Create.CancelAt.Choice)
        case other(String)
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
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

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts7.Subscriptions.Request.Create.InvoiceSettings.CustomFields]>?
        public var description: String?
        public var footer: String?
        public var issuer: StripeContracts7.Subscriptions.Request.Create.InvoiceSettings.Issuer?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts7.Subscriptions.Request.Create.InvoiceSettings.CustomFields]>? = nil,
            description: String? = nil,
            footer: String? = nil,
            issuer: StripeContracts7.Subscriptions.Request.Create.InvoiceSettings.Issuer? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.customFields = customFields
            self.description = description
            self.footer = footer
            self.issuer = issuer
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct Items: Hashable, Sendable, Form.Coded {
        public var billingThresholds: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.Items.BillingThresholds>?
        public var currentTrial: StripeContracts7.Subscriptions.Request.Create.Items.CurrentTrial?
        public var discounts: Stripe.Change<[StripeContracts7.Subscriptions.Request.Create.Items.Discounts]>?
        public var metadata: [String: String]?
        public var price: String?
        public var priceData: StripeContracts7.Subscriptions.Request.Create.Items.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            billingThresholds: Stripe.Change<StripeContracts7.Subscriptions.Request.Create.Items.BillingThresholds>? = nil,
            currentTrial: StripeContracts7.Subscriptions.Request.Create.Items.CurrentTrial? = nil,
            discounts: Stripe.Change<[StripeContracts7.Subscriptions.Request.Create.Items.Discounts]>? = nil,
            metadata: [String: String]? = nil,
            price: String? = nil,
            priceData: StripeContracts7.Subscriptions.Request.Create.Items.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.billingThresholds = billingThresholds
            self.currentTrial = currentTrial
            self.discounts = discounts
            self.metadata = metadata
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    public enum PaymentBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case allowIncomplete = "allow_incomplete"
        case defaultIncomplete = "default_incomplete"
        case errorIfIncomplete = "error_if_incomplete"
        case pendingIfIncomplete = "pending_if_incomplete"
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct PaymentSettings: Hashable, Sendable, Form.Coded {
        public var paymentMethodOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions?
        public var paymentMethodTypes: Stripe.Change<[StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodTypes]>?
        public var saveDefaultPaymentMethod: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.SaveDefaultPaymentMethod?

        @inline(never)
        public init(
            paymentMethodOptions: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodOptions? = nil,
            paymentMethodTypes: Stripe.Change<[StripeContracts7.Subscriptions.Request.Create.PaymentSettings.PaymentMethodTypes]>? = nil,
            saveDefaultPaymentMethod: StripeContracts7.Subscriptions.Request.Create.PaymentSettings.SaveDefaultPaymentMethod? = nil
        ) {
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
            self.saveDefaultPaymentMethod = saveDefaultPaymentMethod
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct PendingInvoiceItemInterval: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.Subscriptions.Request.Create.PendingInvoiceItemInterval.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.Subscriptions.Request.Create.PendingInvoiceItemInterval.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amountPercent: Double?

        public init(destination: String, amountPercent: Double? = nil) {
            self.destination = destination
            self.amountPercent = amountPercent
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    public indirect enum TrialEnd: Hashable, Sendable, Form.Coded {
        case now(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts7.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct TrialSettings: Hashable, Sendable, Form.Coded {
        public var endBehavior: StripeContracts7.Subscriptions.Request.Create.TrialSettings.EndBehavior

        public init(endBehavior: StripeContracts7.Subscriptions.Request.Create.TrialSettings.EndBehavior) {
            self.endBehavior = endBehavior
        }
    }
}

extension StripeContracts7.Subscriptions.Request.MigrateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Subscriptions.Request.MigrateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Migrate.BillingMode.Flexible.ProrationDiscounts {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Migrate.BillingMode.Flexible {
    public enum ProrationDiscounts: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case included
        case itemized
    }
}

extension StripeContracts7.Subscriptions.Request.Migrate.BillingMode.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Migrate.BillingMode {
    @Form(keys: .snake)
    public struct Flexible: Hashable, Sendable, Form.Coded {
        public var prorationDiscounts: StripeContracts7.Subscriptions.Request.Migrate.BillingMode.Flexible.ProrationDiscounts?

        public init(prorationDiscounts: StripeContracts7.Subscriptions.Request.Migrate.BillingMode.Flexible.ProrationDiscounts? = nil) {
            self.prorationDiscounts = prorationDiscounts
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Migrate.BillingMode {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flexible
    }
}

extension StripeContracts7.Subscriptions.Request.Migrate {
    @Form(keys: .snake)
    public struct BillingMode: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts7.Subscriptions.Request.Migrate.BillingMode.TypeValue
        public var flexible: StripeContracts7.Subscriptions.Request.Migrate.BillingMode.Flexible?

        public init(flexible: StripeContracts7.Subscriptions.Request.Migrate.BillingMode.Flexible? = nil) {
            self.flexible = flexible
            self.type = .flexible
        }

        private init(type: StripeContracts7.Subscriptions.Request.Migrate.BillingMode.TypeValue, flexible: StripeContracts7.Subscriptions.Request.Migrate.BillingMode.Flexible?) {
            self.type = type
            self.flexible = flexible
        }
    }
}

extension StripeContracts7.Subscriptions.Request.PauseHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Subscriptions.Request.PauseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Pause.BillFor.OutstandingUsageThrough.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Pause.BillFor.OutstandingUsageThrough {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case now
    }
}

extension StripeContracts7.Subscriptions.Request.Pause.BillFor.UnusedTimeFrom.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Pause.BillFor.UnusedTimeFrom {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case itemCurrentPeriodStart = "item_current_period_start"
        case none
        case now
    }
}

extension StripeContracts7.Subscriptions.Request.Pause.BillFor {
    @Form(keys: .snake)
    public struct OutstandingUsageThrough: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Pause.BillFor.OutstandingUsageThrough.TypeValue

        public init(type: StripeContracts7.Subscriptions.Request.Pause.BillFor.OutstandingUsageThrough.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Pause.BillFor {
    @Form(keys: .snake)
    public struct UnusedTimeFrom: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Pause.BillFor.UnusedTimeFrom.TypeValue

        public init(type: StripeContracts7.Subscriptions.Request.Pause.BillFor.UnusedTimeFrom.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Pause.InvoicingBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Pause {
    @Form(keys: .snake)
    public struct BillFor: Hashable, Sendable, Form.Coded {
        public var outstandingUsageThrough: StripeContracts7.Subscriptions.Request.Pause.BillFor.OutstandingUsageThrough?
        public var unusedTimeFrom: StripeContracts7.Subscriptions.Request.Pause.BillFor.UnusedTimeFrom?

        public init(
            outstandingUsageThrough: StripeContracts7.Subscriptions.Request.Pause.BillFor.OutstandingUsageThrough? = nil,
            unusedTimeFrom: StripeContracts7.Subscriptions.Request.Pause.BillFor.UnusedTimeFrom? = nil
        ) {
            self.outstandingUsageThrough = outstandingUsageThrough
            self.unusedTimeFrom = unusedTimeFrom
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Pause {
    public enum InvoicingBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoice
        case pendingInvoiceItem = "pending_invoice_item"
    }
}

extension StripeContracts7.Subscriptions.Request.ResumeHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Subscriptions.Request.ResumeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Resume.BillingCycleAnchor.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Resume.BillingCycleAnchor {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case now
        case unchanged
    }
}

extension StripeContracts7.Subscriptions.Request.Resume.PaymentBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Resume.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Resume {
    @Form(keys: .snake)
    public struct BillingCycleAnchor: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Resume.BillingCycleAnchor.TypeValue

        public init(type: StripeContracts7.Subscriptions.Request.Resume.BillingCycleAnchor.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Resume {
    public enum PaymentBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case resumeOnPaymentAttempt = "resume_on_payment_attempt"
        case resumeOnPaymentSuccess = "resume_on_payment_success"
    }
}

extension StripeContracts7.Subscriptions.Request.Resume {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts7.Subscriptions.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Subscriptions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.End.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.End {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minItemPeriodEnd = "min_item_period_end"
        case timestamp
    }
}

extension StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.Start.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.Start {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case maxItemPeriodStart = "max_item_period_start"
        case now
        case timestamp
    }
}

extension StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period {
    @Form(keys: .snake)
    public struct End: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.End.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.End.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period {
    @Form(keys: .snake)
    public struct Start: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.Start.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.Start.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems {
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

extension StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
        public var end: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.End
        public var start: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.Start

        public init(end: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.End, start: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period.Start) {
            self.end = end
            self.start = start
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var taxBehavior: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            taxBehavior: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.PriceData.TaxBehavior? = nil,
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

extension StripeContracts7.Subscriptions.Request.Update.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.Subscriptions.Request.Update.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Update.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts7.Subscriptions.Request.Update.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.BillingCycleAnchor.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.BillingCycleAnchor {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case now
        case unchanged
    }
}

extension StripeContracts7.Subscriptions.Request.Update.BillingSchedules.AppliesTo.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.BillingSchedules.AppliesTo {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case price
    }
}

extension StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil.Duration.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil.Duration {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil.Duration.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil.Duration.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case duration
        case timestamp
    }
}

extension StripeContracts7.Subscriptions.Request.Update.BillingSchedules {
    @Form(keys: .snake)
    public struct AppliesTo: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts7.Subscriptions.Request.Update.BillingSchedules.AppliesTo.TypeValue
        public var price: String?

        public init(price: String? = nil) {
            self.price = price
            self.type = .price
        }

        private init(type: StripeContracts7.Subscriptions.Request.Update.BillingSchedules.AppliesTo.TypeValue, price: String?) {
            self.type = type
            self.price = price
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.BillingSchedules {
    @Form(keys: .snake)
    public struct BillUntil: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil.TypeValue
        public var duration: StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil.Duration?
        public var timestamp: Int64?

        public init(
            type: StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil.TypeValue,
            duration: StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil.Duration? = nil,
            timestamp: Int64? = nil
        ) {
            self.type = type
            self.duration = duration
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.CancelAt.Choice {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.CancelAt {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if let value = Stripe.read(StripeContracts7.Subscriptions.Request.Update.CancelAt.Choice.fields, node) { return .choice(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .choice(let value): try StripeContracts7.Subscriptions.Request.Update.CancelAt.Choice.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts7.Subscriptions.Request.Update.CancelAt {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case maxBilledUntil = "max_billed_until"
        case maxPeriodEnd = "max_period_end"
        case minPeriodEnd = "min_period_end"
    }
}

extension StripeContracts7.Subscriptions.Request.Update.CancellationDetails.Feedback {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.CancellationDetails {
    public enum Feedback: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension StripeContracts7.Subscriptions.Request.Update.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.Subscriptions.Request.Update.InvoiceSettings {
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

extension StripeContracts7.Subscriptions.Request.Update.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Update.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts7.Subscriptions.Request.Update.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.Items.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.Items.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.Subscriptions.Request.Update.Items.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.Items.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.Subscriptions.Request.Update.Items.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.Subscriptions.Request.Update.Items.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.Items.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.Subscriptions.Request.Update.Items {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var usageGte: Int64

        public init(usageGte: Int64) {
            self.usageGte = usageGte
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.Items {
    @Form(keys: .snake)
    public struct CurrentTrial: Hashable, Sendable, Form.Coded {
        public var trialOffer: String

        public init(trialOffer: String) {
            self.trialOffer = trialOffer
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.Items {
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

extension StripeContracts7.Subscriptions.Request.Update.Items {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var recurring: StripeContracts7.Subscriptions.Request.Update.Items.PriceData.Recurring
        public var taxBehavior: StripeContracts7.Subscriptions.Request.Update.Items.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            recurring: StripeContracts7.Subscriptions.Request.Update.Items.PriceData.Recurring,
            taxBehavior: StripeContracts7.Subscriptions.Request.Update.Items.PriceData.TaxBehavior? = nil,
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

extension StripeContracts7.Subscriptions.Request.Update.PauseCollection.Behavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PauseCollection {
    public enum Behavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case keepAsDraft = "keep_as_draft"
        case markUncollectible = "mark_uncollectible"
        case void
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions {
    public enum TransactionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case personal
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var transactionType: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType?

        public init(transactionType: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions.TransactionType? = nil) {
            self.transactionType = transactionType
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact {
    public enum PreferredLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case de
        case en
        case fr
        case nl
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails {
    @Form(keys: .snake)
    public struct RegisteredAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails {
    public enum RegistrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chEin = "ch_ein"
        case deHrb = "de_hrb"
        case dkCvr = "dk_cvr"
        case esCif = "es_cif"
        case fiTunnus = "fi_tunnus"
        case frSiren = "fr_siren"
        case frSiret = "fr_siret"
        case itRea = "it_rea"
        case nlKvk = "nl_kvk"
        case noOrgNumber = "no_org_number"
        case noPno = "no_pno"
        case seOrgNumber = "se_org_number"
        case sePno = "se_pno"
        case ukCrn = "uk_crn"
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie {
    @Form(keys: .snake)
    public struct CompanyDetails: Hashable, Sendable, Form.Coded {
        public var registeredAddress: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>?
        public var registeredName: String?
        public var registrationNumber: String?
        public var registrationType: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>?
        public var vat: String?

        public init(
            registeredAddress: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegisteredAddress>? = nil,
            registeredName: String? = nil,
            registrationNumber: String? = nil,
            registrationType: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails.RegistrationType>? = nil,
            vat: String? = nil
        ) {
            self.registeredAddress = registeredAddress
            self.registeredName = registeredName
            self.registrationNumber = registrationNumber
            self.registrationType = registrationType
            self.vat = vat
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Blik {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Network {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.MandateOptions.AmountType?
        public var description: String?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.MandateOptions.AmountType? = nil,
            description: String? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case amex
        case cartesBancaires = "cartes_bancaires"
        case diners
        case discover
        case eftposAu = "eftpos_au"
        case girocard
        case interac
        case jcb
        case link
        case mastercard
        case unionpay
        case unknown
        case visa
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card {
    public enum RequestThreeDSecure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case automatic
        case challenge
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer {
    @Form(keys: .snake)
    public struct EuBankTransfer: Hashable, Sendable, Form.Coded {
        public var country: String

        public init(country: String) {
            self.country = country
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance {
    @Form(keys: .snake)
    public struct BankTransfer: Hashable, Sendable, Form.Coded {
        public var euBankTransfer: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer?
        public var type: String?

        public init(euBankTransfer: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer.EuBankTransfer? = nil, type: String? = nil) {
            self.euBankTransfer = euBankTransfer
            self.type = type
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dependantSupport = "dependant_support"
        case government
        case loan
        case mortgage
        case other
        case pension
        case personal
        case retail
        case salary
        case tax
        case utility
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Payto {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var purpose: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose?

        public init(amount: Int64? = nil, purpose: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions.Purpose? = nil) {
            self.amount = amount
            self.purpose = purpose
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions {
    public enum AmountIncludesIof: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions {
    public enum PaymentSchedule: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountIncludesIof: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof?
        public var endDate: String?
        public var paymentSchedule: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule?

        public init(
            amount: Int64? = nil,
            amountIncludesIof: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.AmountIncludesIof? = nil,
            endDate: String? = nil,
            paymentSchedule: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions.PaymentSchedule? = nil
        ) {
            self.amount = amount
            self.amountIncludesIof = amountIncludesIof
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions.AmountType? = nil,
            description: String? = nil,
            endDate: Int64? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters {
    public enum AccountSubcategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var accountSubcategories: [StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]?

        public init(accountSubcategories: [StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters.AccountSubcategories]? = nil) {
            self.accountSubcategories = accountSubcategories
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount {
    @Form(keys: .snake)
    public struct FinancialConnections: Hashable, Sendable, Form.Coded {
        public var filters: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters?
        public var permissions: [StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]?
        public var prefetch: [StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]?

        public init(
            filters: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Filters? = nil,
            permissions: [StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Permissions]? = nil,
            prefetch: [StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections.Prefetch]? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount {
    public enum VerificationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions?
        public var verificationMethod: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod?

        public init(
            mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.MandateOptions? = nil,
            verificationMethod: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit.VerificationMethod? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Bancontact: Hashable, Sendable, Form.Coded {
        public var preferredLanguage: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage?

        public init(preferredLanguage: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact.PreferredLanguage? = nil) {
            self.preferredLanguage = preferredLanguage
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Billie: Hashable, Sendable, Form.Coded {
        public var companyDetails: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails>?

        public init(companyDetails: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie.CompanyDetails>? = nil) {
            self.companyDetails = companyDetails
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Blik: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Blik.MandateOptions?

        public init(mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Blik.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.MandateOptions?
        public var network: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Network?
        public var requestThreeDSecure: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure?

        public init(
            mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.MandateOptions? = nil,
            network: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.Network? = nil,
            requestThreeDSecure: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card.RequestThreeDSecure? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.network = network
            self.requestThreeDSecure = requestThreeDSecure
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct CustomerBalance: Hashable, Sendable, Form.Coded {
        public var bankTransfer: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer?
        public var fundingType: String?

        public init(bankTransfer: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance.BankTransfer? = nil, fundingType: String? = nil) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions?

        public init(mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Payto.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var expiresAfterSeconds: Int64?
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions?

        public init(expiresAfterSeconds: Int64? = nil, mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix.MandateOptions? = nil) {
            self.expiresAfterSeconds = expiresAfterSeconds
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var financialConnections: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections?
        public var verificationMethod: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod?

        public init(
            financialConnections: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.FinancialConnections? = nil,
            verificationMethod: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.verificationMethod = verificationMethod
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodTypes {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings.SaveDefaultPaymentMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var acssDebit: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit>?
        public var bancontact: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact>?
        public var billie: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie>?
        public var blik: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Blik>?
        public var card: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card>?
        public var customerBalance: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance>?
        public var konbini: Stripe.Change<[String: String]>?
        public var payto: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Payto>?
        public var pix: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix>?
        public var sepaDebit: Stripe.Change<[String: String]>?
        public var upi: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Upi>?
        public var usBankAccount: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount>?

        @inline(never)
        public init(
            acssDebit: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.AcssDebit>? = nil,
            bancontact: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Bancontact>? = nil,
            billie: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Billie>? = nil,
            blik: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Blik>? = nil,
            card: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Card>? = nil,
            customerBalance: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.CustomerBalance>? = nil,
            konbini: Stripe.Change<[String: String]>? = nil,
            payto: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Payto>? = nil,
            pix: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Pix>? = nil,
            sepaDebit: Stripe.Change<[String: String]>? = nil,
            upi: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.Upi>? = nil,
            usBankAccount: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions.UsBankAccount>? = nil
        ) {
            self.acssDebit = acssDebit
            self.bancontact = bancontact
            self.billie = billie
            self.blik = blik
            self.card = card
            self.customerBalance = customerBalance
            self.konbini = konbini
            self.payto = payto
            self.pix = pix
            self.sepaDebit = sepaDebit
            self.upi = upi
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings {
    public enum PaymentMethodTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case achCreditTransfer = "ach_credit_transfer"
        case achDebit = "ach_debit"
        case acssDebit = "acss_debit"
        case affirm
        case alipay
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case custom
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case jpCreditTransfer = "jp_credit_transfer"
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case link
        case mbWay = "mb_way"
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case satispay
        case sepaCreditTransfer = "sepa_credit_transfer"
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PaymentSettings {
    public enum SaveDefaultPaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case off
        case onSubscription = "on_subscription"
    }
}

extension StripeContracts7.Subscriptions.Request.Update.PendingInvoiceItemInterval.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.PendingInvoiceItemInterval {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.Subscriptions.Request.Update.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.TrialEnd {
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

extension StripeContracts7.Subscriptions.Request.Update.TrialSettings.EndBehavior.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.TrialSettings.EndBehavior.MissingPaymentMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Update.TrialSettings.EndBehavior {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case now
        case unchanged
    }
}

extension StripeContracts7.Subscriptions.Request.Update.TrialSettings.EndBehavior {
    public enum MissingPaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancel
        case createInvoice = "create_invoice"
        case pause
    }
}

extension StripeContracts7.Subscriptions.Request.Update.TrialSettings {
    @Form(keys: .snake)
    public struct EndBehavior: Hashable, Sendable, Form.Coded {
        public var billingCycleAnchor: StripeContracts7.Subscriptions.Request.Update.TrialSettings.EndBehavior.BillingCycleAnchor?
        public var missingPaymentMethod: StripeContracts7.Subscriptions.Request.Update.TrialSettings.EndBehavior.MissingPaymentMethod?

        public init(
            billingCycleAnchor: StripeContracts7.Subscriptions.Request.Update.TrialSettings.EndBehavior.BillingCycleAnchor? = nil,
            missingPaymentMethod: StripeContracts7.Subscriptions.Request.Update.TrialSettings.EndBehavior.MissingPaymentMethod? = nil
        ) {
            self.billingCycleAnchor = billingCycleAnchor
            self.missingPaymentMethod = missingPaymentMethod
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct AddInvoiceItems: Hashable, Sendable, Form.Coded {
        public var discountable: Bool?
        public var discounts: [StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Discounts]?
        public var metadata: [String: String]?
        public var period: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period?
        public var price: String?
        public var priceData: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            discountable: Bool? = nil,
            discounts: [StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Discounts]? = nil,
            metadata: [String: String]? = nil,
            period: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.Period? = nil,
            price: String? = nil,
            priceData: StripeContracts7.Subscriptions.Request.Update.AddInvoiceItems.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.discountable = discountable
            self.discounts = discounts
            self.metadata = metadata
            self.period = period
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts7.Subscriptions.Request.Update.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts7.Subscriptions.Request.Update.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct BillingCycleAnchor: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.Subscriptions.Request.Update.BillingCycleAnchor.TypeValue

        public init(type: StripeContracts7.Subscriptions.Request.Update.BillingCycleAnchor.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct BillingSchedules: Hashable, Sendable, Form.Coded {
        public var appliesTo: [StripeContracts7.Subscriptions.Request.Update.BillingSchedules.AppliesTo]?
        public var billUntil: StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil?
        public var key: String?

        public init(
            appliesTo: [StripeContracts7.Subscriptions.Request.Update.BillingSchedules.AppliesTo]? = nil,
            billUntil: StripeContracts7.Subscriptions.Request.Update.BillingSchedules.BillUntil? = nil,
            key: String? = nil
        ) {
            self.appliesTo = appliesTo
            self.billUntil = billUntil
            self.key = key
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var amountGte: Int64?
        public var resetBillingCycleAnchor: Bool?

        public init(amountGte: Int64? = nil, resetBillingCycleAnchor: Bool? = nil) {
            self.amountGte = amountGte
            self.resetBillingCycleAnchor = resetBillingCycleAnchor
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    public indirect enum CancelAt: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case choice(StripeContracts7.Subscriptions.Request.Update.CancelAt.Choice)
        case other(String)
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct CancellationDetails: Hashable, Sendable, Form.Coded {
        public var comment: Stripe.Change<String>?
        public var feedback: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.CancellationDetails.Feedback>?
        public var feedbackOption: String?

        public init(comment: Stripe.Change<String>? = nil, feedback: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.CancellationDetails.Feedback>? = nil, feedbackOption: String? = nil) {
            self.comment = comment
            self.feedback = feedback
            self.feedbackOption = feedbackOption
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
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

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.InvoiceSettings.CustomFields]>?
        public var description: Stripe.Change<String>?
        public var footer: Stripe.Change<String>?
        public var issuer: StripeContracts7.Subscriptions.Request.Update.InvoiceSettings.Issuer?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.InvoiceSettings.CustomFields]>? = nil,
            description: Stripe.Change<String>? = nil,
            footer: Stripe.Change<String>? = nil,
            issuer: StripeContracts7.Subscriptions.Request.Update.InvoiceSettings.Issuer? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.customFields = customFields
            self.description = description
            self.footer = footer
            self.issuer = issuer
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct Items: Hashable, Sendable, Form.Coded {
        public var billingThresholds: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.Items.BillingThresholds>?
        public var clearUsage: Bool?
        public var currentTrial: StripeContracts7.Subscriptions.Request.Update.Items.CurrentTrial?
        public var deleted: Bool?
        public var discounts: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.Items.Discounts]>?
        public var id: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var price: String?
        public var priceData: StripeContracts7.Subscriptions.Request.Update.Items.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            billingThresholds: Stripe.Change<StripeContracts7.Subscriptions.Request.Update.Items.BillingThresholds>? = nil,
            clearUsage: Bool? = nil,
            currentTrial: StripeContracts7.Subscriptions.Request.Update.Items.CurrentTrial? = nil,
            deleted: Bool? = nil,
            discounts: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.Items.Discounts]>? = nil,
            id: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            price: String? = nil,
            priceData: StripeContracts7.Subscriptions.Request.Update.Items.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.billingThresholds = billingThresholds
            self.clearUsage = clearUsage
            self.currentTrial = currentTrial
            self.deleted = deleted
            self.discounts = discounts
            self.id = id
            self.metadata = metadata
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct PauseCollection: Hashable, Sendable, Form.Coded {
        public var behavior: StripeContracts7.Subscriptions.Request.Update.PauseCollection.Behavior
        public var resumesAt: Int64?

        public init(behavior: StripeContracts7.Subscriptions.Request.Update.PauseCollection.Behavior, resumesAt: Int64? = nil) {
            self.behavior = behavior
            self.resumesAt = resumesAt
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    public enum PaymentBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case allowIncomplete = "allow_incomplete"
        case defaultIncomplete = "default_incomplete"
        case errorIfIncomplete = "error_if_incomplete"
        case pendingIfIncomplete = "pending_if_incomplete"
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct PaymentSettings: Hashable, Sendable, Form.Coded {
        public var paymentMethodOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions?
        public var paymentMethodTypes: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodTypes]>?
        public var saveDefaultPaymentMethod: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.SaveDefaultPaymentMethod?

        @inline(never)
        public init(
            paymentMethodOptions: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodOptions? = nil,
            paymentMethodTypes: Stripe.Change<[StripeContracts7.Subscriptions.Request.Update.PaymentSettings.PaymentMethodTypes]>? = nil,
            saveDefaultPaymentMethod: StripeContracts7.Subscriptions.Request.Update.PaymentSettings.SaveDefaultPaymentMethod? = nil
        ) {
            self.paymentMethodOptions = paymentMethodOptions
            self.paymentMethodTypes = paymentMethodTypes
            self.saveDefaultPaymentMethod = saveDefaultPaymentMethod
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct PendingInvoiceItemInterval: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.Subscriptions.Request.Update.PendingInvoiceItemInterval.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.Subscriptions.Request.Update.PendingInvoiceItemInterval.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amountPercent: Double?

        public init(destination: String, amountPercent: Double? = nil) {
            self.destination = destination
            self.amountPercent = amountPercent
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    public indirect enum TrialEnd: Hashable, Sendable, Form.Coded {
        case now(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts7.Subscriptions.Request.Update {
    @Form(keys: .snake)
    public struct TrialSettings: Hashable, Sendable, Form.Coded {
        public var endBehavior: StripeContracts7.Subscriptions.Request.Update.TrialSettings.EndBehavior

        public init(endBehavior: StripeContracts7.Subscriptions.Request.Update.TrialSettings.EndBehavior) {
            self.endBehavior = endBehavior
        }
    }
}

extension StripeContracts7.Subscriptions.Request.Delete.CancellationDetails.Feedback {
    public var description: String { rawValue }
}

extension StripeContracts7.Subscriptions.Request.Delete.CancellationDetails {
    public enum Feedback: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension StripeContracts7.Subscriptions.Request.Delete {
    @Form(keys: .snake)
    public struct CancellationDetails: Hashable, Sendable, Form.Coded {
        public var comment: Stripe.Change<String>?
        public var feedback: Stripe.Change<StripeContracts7.Subscriptions.Request.Delete.CancellationDetails.Feedback>?
        public var feedbackOption: String?

        public init(comment: Stripe.Change<String>? = nil, feedback: Stripe.Change<StripeContracts7.Subscriptions.Request.Delete.CancellationDetails.Feedback>? = nil, feedbackOption: String? = nil) {
            self.comment = comment
            self.feedback = feedback
            self.feedbackOption = feedbackOption
        }
    }
}
