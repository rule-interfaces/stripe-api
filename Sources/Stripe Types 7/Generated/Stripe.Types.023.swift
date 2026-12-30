public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public var automaticTax: Stripe.SubscriptionAutomaticTax
        public var billingCycleAnchor: Int64
        public var collectionMethod: Stripe.Subscription.CollectionMethod
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var customer: Stripe.Subscription.Customer
        public var discounts: [Stripe.Expandable<Stripe.Discount>]
        public var id: String
        public var invoiceSettings: Stripe.SubscriptionsResourceSubscriptionInvoiceSettings
        public var items: Stripe.Subscription.Items
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.Subscription.Object
        public var startDate: Int64
        public var status: Stripe.Subscription.Status
        public var application: Stripe.Subscription.Application?
        public var applicationFeePercent: Double?
        public var billingCycleAnchorConfig: Stripe.SubscriptionsResourceBillingCycleAnchorConfig?
        public var billingMode: Stripe.SubscriptionsResourceBillingMode?
        public var billingSchedules: [Stripe.SubscriptionsResourceBillingSchedules]?
        public var billingThresholds: Stripe.SubscriptionBillingThresholds?
        public var cancelAt: Int64?
        public var cancelAtPeriodEnd: Bool?
        public var canceledAt: Int64?
        public var cancellationDetails: Stripe.CancellationDetails?
        public var collectionDetails: Stripe.SubscriptionsResourceCollectionDetails?
        public var customerAccount: String?
        public var daysUntilDue: Int64?
        public var defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?
        public var defaultSource: Stripe.Subscription.DefaultSource?
        public var defaultTaxRates: [Stripe.TaxRate]?
        public var description: String?
        public var endedAt: Int64?
        public var latestInvoice: Stripe.Expandable<Stripe.Invoice>?
        public var managedPayments: Stripe.SmorResourceManagedPayments?
        public var nextPendingInvoiceItemInvoice: Int64?
        public var onBehalfOf: Stripe.Expandable<Stripe.Account>?
        public var pauseCollection: Stripe.SubscriptionsResourcePauseCollection?
        public var paymentSettings: Stripe.SubscriptionsResourcePaymentSettings?
        public var pendingInvoiceItemInterval: Stripe.SubscriptionPendingInvoiceItemInterval?
        public var pendingSetupIntent: Stripe.Expandable<Stripe.SetupIntent>?
        public var pendingUpdate: Stripe.SubscriptionsResourcePendingUpdate?
        public var presentmentDetails: Stripe.SubscriptionsResourceSubscriptionPresentmentDetails?
        public var schedule: Stripe.Expandable<Stripe.SubscriptionSchedule>?
        public var statusDetails: Stripe.SubscriptionsResourceStatusDetailsPublic?
        public var testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?
        public var transferData: Stripe.SubscriptionTransferData?
        public var trialEnd: Int64?
        public var trialSettings: Stripe.SubscriptionsResourceTrialSettingsTrialSettings?
        public var trialStart: Int64?

        @inline(never)
        public init(
            automaticTax: Stripe.SubscriptionAutomaticTax,
            billingCycleAnchor: Int64,
            collectionMethod: Stripe.Subscription.CollectionMethod,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customer: Stripe.Subscription.Customer,
            discounts: [Stripe.Expandable<Stripe.Discount>],
            id: String,
            invoiceSettings: Stripe.SubscriptionsResourceSubscriptionInvoiceSettings,
            items: Stripe.Subscription.Items,
            livemode: Bool,
            metadata: [String: String],
            startDate: Int64,
            status: Stripe.Subscription.Status,
            application: Stripe.Subscription.Application? = nil,
            applicationFeePercent: Double? = nil,
            billingCycleAnchorConfig: Stripe.SubscriptionsResourceBillingCycleAnchorConfig? = nil,
            billingMode: Stripe.SubscriptionsResourceBillingMode? = nil,
            billingSchedules: [Stripe.SubscriptionsResourceBillingSchedules]? = nil,
            billingThresholds: Stripe.SubscriptionBillingThresholds? = nil,
            cancelAt: Int64? = nil,
            cancelAtPeriodEnd: Bool? = nil,
            canceledAt: Int64? = nil,
            cancellationDetails: Stripe.CancellationDetails? = nil,
            collectionDetails: Stripe.SubscriptionsResourceCollectionDetails? = nil,
            customerAccount: String? = nil,
            daysUntilDue: Int64? = nil,
            defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>? = nil,
            defaultSource: Stripe.Subscription.DefaultSource? = nil,
            defaultTaxRates: [Stripe.TaxRate]? = nil,
            description: String? = nil,
            endedAt: Int64? = nil,
            latestInvoice: Stripe.Expandable<Stripe.Invoice>? = nil,
            managedPayments: Stripe.SmorResourceManagedPayments? = nil,
            nextPendingInvoiceItemInvoice: Int64? = nil,
            onBehalfOf: Stripe.Expandable<Stripe.Account>? = nil,
            pauseCollection: Stripe.SubscriptionsResourcePauseCollection? = nil,
            paymentSettings: Stripe.SubscriptionsResourcePaymentSettings? = nil,
            pendingInvoiceItemInterval: Stripe.SubscriptionPendingInvoiceItemInterval? = nil,
            pendingSetupIntent: Stripe.Expandable<Stripe.SetupIntent>? = nil,
            pendingUpdate: Stripe.SubscriptionsResourcePendingUpdate? = nil,
            presentmentDetails: Stripe.SubscriptionsResourceSubscriptionPresentmentDetails? = nil,
            schedule: Stripe.Expandable<Stripe.SubscriptionSchedule>? = nil,
            statusDetails: Stripe.SubscriptionsResourceStatusDetailsPublic? = nil,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>? = nil,
            transferData: Stripe.SubscriptionTransferData? = nil,
            trialEnd: Int64? = nil,
            trialSettings: Stripe.SubscriptionsResourceTrialSettingsTrialSettings? = nil,
            trialStart: Int64? = nil
        ) {
            self.automaticTax = automaticTax
            self.billingCycleAnchor = billingCycleAnchor
            self.collectionMethod = collectionMethod
            self.created = created
            self.currency = currency
            self.customer = customer
            self.discounts = discounts
            self.id = id
            self.invoiceSettings = invoiceSettings
            self.items = items
            self.livemode = livemode
            self.metadata = metadata
            self.startDate = startDate
            self.status = status
            self.application = application
            self.applicationFeePercent = applicationFeePercent
            self.billingCycleAnchorConfig = billingCycleAnchorConfig
            self.billingMode = billingMode
            self.billingSchedules = billingSchedules
            self.billingThresholds = billingThresholds
            self.cancelAt = cancelAt
            self.cancelAtPeriodEnd = cancelAtPeriodEnd
            self.canceledAt = canceledAt
            self.cancellationDetails = cancellationDetails
            self.collectionDetails = collectionDetails
            self.customerAccount = customerAccount
            self.daysUntilDue = daysUntilDue
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultSource = defaultSource
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.endedAt = endedAt
            self.latestInvoice = latestInvoice
            self.managedPayments = managedPayments
            self.nextPendingInvoiceItemInvoice = nextPendingInvoiceItemInvoice
            self.onBehalfOf = onBehalfOf
            self.pauseCollection = pauseCollection
            self.paymentSettings = paymentSettings
            self.pendingInvoiceItemInterval = pendingInvoiceItemInterval
            self.pendingSetupIntent = pendingSetupIntent
            self.pendingUpdate = pendingUpdate
            self.presentmentDetails = presentmentDetails
            self.schedule = schedule
            self.statusDetails = statusDetails
            self.testClock = testClock
            self.transferData = transferData
            self.trialEnd = trialEnd
            self.trialSettings = trialSettings
            self.trialStart = trialStart
            self.object = .subscription
        }

        private init(
            automaticTax: Stripe.SubscriptionAutomaticTax,
            billingCycleAnchor: Int64,
            collectionMethod: Stripe.Subscription.CollectionMethod,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customer: Stripe.Subscription.Customer,
            discounts: [Stripe.Expandable<Stripe.Discount>],
            id: String,
            invoiceSettings: Stripe.SubscriptionsResourceSubscriptionInvoiceSettings,
            items: Stripe.Subscription.Items,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.Subscription.Object,
            startDate: Int64,
            status: Stripe.Subscription.Status,
            application: Stripe.Subscription.Application?,
            applicationFeePercent: Double?,
            billingCycleAnchorConfig: Stripe.SubscriptionsResourceBillingCycleAnchorConfig?,
            billingMode: Stripe.SubscriptionsResourceBillingMode?,
            billingSchedules: [Stripe.SubscriptionsResourceBillingSchedules]?,
            billingThresholds: Stripe.SubscriptionBillingThresholds?,
            cancelAt: Int64?,
            cancelAtPeriodEnd: Bool?,
            canceledAt: Int64?,
            cancellationDetails: Stripe.CancellationDetails?,
            collectionDetails: Stripe.SubscriptionsResourceCollectionDetails?,
            customerAccount: String?,
            daysUntilDue: Int64?,
            defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?,
            defaultSource: Stripe.Subscription.DefaultSource?,
            defaultTaxRates: [Stripe.TaxRate]?,
            description: String?,
            endedAt: Int64?,
            latestInvoice: Stripe.Expandable<Stripe.Invoice>?,
            managedPayments: Stripe.SmorResourceManagedPayments?,
            nextPendingInvoiceItemInvoice: Int64?,
            onBehalfOf: Stripe.Expandable<Stripe.Account>?,
            pauseCollection: Stripe.SubscriptionsResourcePauseCollection?,
            paymentSettings: Stripe.SubscriptionsResourcePaymentSettings?,
            pendingInvoiceItemInterval: Stripe.SubscriptionPendingInvoiceItemInterval?,
            pendingSetupIntent: Stripe.Expandable<Stripe.SetupIntent>?,
            pendingUpdate: Stripe.SubscriptionsResourcePendingUpdate?,
            presentmentDetails: Stripe.SubscriptionsResourceSubscriptionPresentmentDetails?,
            schedule: Stripe.Expandable<Stripe.SubscriptionSchedule>?,
            statusDetails: Stripe.SubscriptionsResourceStatusDetailsPublic?,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?,
            transferData: Stripe.SubscriptionTransferData?,
            trialEnd: Int64?,
            trialSettings: Stripe.SubscriptionsResourceTrialSettingsTrialSettings?,
            trialStart: Int64?
        ) {
            self.automaticTax = automaticTax
            self.billingCycleAnchor = billingCycleAnchor
            self.collectionMethod = collectionMethod
            self.created = created
            self.currency = currency
            self.customer = customer
            self.discounts = discounts
            self.id = id
            self.invoiceSettings = invoiceSettings
            self.items = items
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.startDate = startDate
            self.status = status
            self.application = application
            self.applicationFeePercent = applicationFeePercent
            self.billingCycleAnchorConfig = billingCycleAnchorConfig
            self.billingMode = billingMode
            self.billingSchedules = billingSchedules
            self.billingThresholds = billingThresholds
            self.cancelAt = cancelAt
            self.cancelAtPeriodEnd = cancelAtPeriodEnd
            self.canceledAt = canceledAt
            self.cancellationDetails = cancellationDetails
            self.collectionDetails = collectionDetails
            self.customerAccount = customerAccount
            self.daysUntilDue = daysUntilDue
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultSource = defaultSource
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.endedAt = endedAt
            self.latestInvoice = latestInvoice
            self.managedPayments = managedPayments
            self.nextPendingInvoiceItemInvoice = nextPendingInvoiceItemInvoice
            self.onBehalfOf = onBehalfOf
            self.pauseCollection = pauseCollection
            self.paymentSettings = paymentSettings
            self.pendingInvoiceItemInterval = pendingInvoiceItemInterval
            self.pendingSetupIntent = pendingSetupIntent
            self.pendingUpdate = pendingUpdate
            self.presentmentDetails = presentmentDetails
            self.schedule = schedule
            self.statusDetails = statusDetails
            self.testClock = testClock
            self.transferData = transferData
            self.trialEnd = trialEnd
            self.trialSettings = trialSettings
            self.trialStart = trialStart
        }
    }
}

extension Stripe.Subscription.Application {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("application") { return .deletedApplication(try Stripe.DeletedApplication.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("application") { return .application(try Stripe.Application.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .application(let value): try Stripe.Application.coder.json(value)
                case .deletedApplication(let value): try Stripe.DeletedApplication.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Subscription.CollectionMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "charge_automatically": .chargeAutomatically
            case "send_invoice": .sendInvoice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chargeAutomatically: "charge_automatically"
        case .sendInvoice: "send_invoice"
        case .other(let value): value
        }
    }
}

extension Stripe.Subscription.Customer {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("customer") { return .deletedCustomer(try Stripe.DeletedCustomer.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("customer") { return .customer(try Stripe.Customer.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .customer(let value): try Stripe.Customer.coder.json(value)
                case .deletedCustomer(let value): try Stripe.DeletedCustomer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Subscription.DefaultSource {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("source") { return .source(try Stripe.Source.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("card") { return .card(try Stripe.Card.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("bank_account") { return .bankAccount(try Stripe.BankAccount.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .bankAccount(let value): try Stripe.BankAccount.coder.json(value)
                case .card(let value): try Stripe.Card.coder.json(value)
                case .source(let value): try Stripe.Source.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Subscription.Items.Object {
    public var description: String { rawValue }
}

extension Stripe.Subscription.Items {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.Subscription.Object {
    public var description: String { rawValue }
}

extension Stripe.Subscription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "canceled": .canceled
            case "incomplete": .incomplete
            case "incomplete_expired": .incompleteExpired
            case "past_due": .pastDue
            case "paused": .paused
            case "trialing": .trialing
            case "unpaid": .unpaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .canceled: "canceled"
        case .incomplete: "incomplete"
        case .incompleteExpired: "incomplete_expired"
        case .pastDue: "past_due"
        case .paused: "paused"
        case .trialing: "trialing"
        case .unpaid: "unpaid"
        case .other(let value): value
        }
    }
}

extension Stripe.Subscription {
    public enum Application: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case application(Stripe.Application)
        indirect case deletedApplication(Stripe.DeletedApplication)
        case other(JSON)
    }
}

extension Stripe.Subscription {
    public enum CollectionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargeAutomatically
        case sendInvoice
        case other(String)
    }
}

extension Stripe.Subscription {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.Subscription {
    public enum DefaultSource: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case bankAccount(Stripe.BankAccount)
        indirect case card(Stripe.Card)
        indirect case source(Stripe.Source)
        case other(JSON)
    }
}

extension Stripe.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.SubscriptionItem]
        public var hasMore: Bool
        public let object: Stripe.Subscription.Items.Object
        public var url: String

        public init(data: [Stripe.SubscriptionItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.SubscriptionItem], hasMore: Bool, object: Stripe.Subscription.Items.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.Subscription {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscription
    }
}

extension Stripe.Subscription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case canceled
        case incomplete
        case incompleteExpired
        case pastDue
        case paused
        case trialing
        case unpaid
        case other(String)
    }
}
