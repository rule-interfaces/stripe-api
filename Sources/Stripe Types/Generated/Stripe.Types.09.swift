public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5
public import Stripe_Types_6
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Quote: Hashable, Sendable, JSON.Coded {
        public var amountSubtotal: Int64
        public var amountTotal: Int64
        public var automaticTax: Stripe.QuotesResourceAutomaticTax
        public var collectionMethod: Stripe.Quote.CollectionMethod
        public var computed: Stripe.QuotesResourceComputed
        public var created: Int64
        public var discounts: [Stripe.Expandable<Stripe.Discount>]
        public var expiresAt: Int64
        public var id: String
        public var invoiceSettings: Stripe.InvoiceSettingQuoteSetting
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.Quote.Object
        public var status: Stripe.Quote.Status
        public var statusTransitions: Stripe.QuotesResourceStatusTransitions
        public var subscriptionData: Stripe.QuotesResourceSubscriptionDataSubscriptionData
        public var totalDetails: Stripe.QuotesResourceTotalDetails
        public var application: Stripe.Quote.Application?
        public var applicationFeeAmount: Int64?
        public var applicationFeePercent: Double?
        public var currency: String?
        public var customer: Stripe.Quote.Customer?
        public var customerAccount: String?
        public var defaultTaxRates: [Stripe.Expandable<Stripe.TaxRate>]?
        public var description: String?
        public var footer: String?
        public var fromQuote: Stripe.QuotesResourceFromQuote?
        public var header: String?
        public var invoice: Stripe.Quote.Invoice?
        public var lineItems: Stripe.Quote.LineItems?
        public var number: String?
        public var onBehalfOf: Stripe.Expandable<Stripe.Account>?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        public var subscriptionSchedule: Stripe.Expandable<Stripe.SubscriptionSchedule>?
        public var testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?
        public var transferData: Stripe.QuotesResourceTransferData?

        @inline(never)
        public init(
            amountSubtotal: Int64,
            amountTotal: Int64,
            automaticTax: Stripe.QuotesResourceAutomaticTax,
            collectionMethod: Stripe.Quote.CollectionMethod,
            computed: Stripe.QuotesResourceComputed,
            created: Int64,
            discounts: [Stripe.Expandable<Stripe.Discount>],
            expiresAt: Int64,
            id: String,
            invoiceSettings: Stripe.InvoiceSettingQuoteSetting,
            livemode: Bool,
            metadata: [String: String],
            status: Stripe.Quote.Status,
            statusTransitions: Stripe.QuotesResourceStatusTransitions,
            subscriptionData: Stripe.QuotesResourceSubscriptionDataSubscriptionData,
            totalDetails: Stripe.QuotesResourceTotalDetails,
            application: Stripe.Quote.Application? = nil,
            applicationFeeAmount: Int64? = nil,
            applicationFeePercent: Double? = nil,
            currency: String? = nil,
            customer: Stripe.Quote.Customer? = nil,
            customerAccount: String? = nil,
            defaultTaxRates: [Stripe.Expandable<Stripe.TaxRate>]? = nil,
            description: String? = nil,
            footer: String? = nil,
            fromQuote: Stripe.QuotesResourceFromQuote? = nil,
            header: String? = nil,
            invoice: Stripe.Quote.Invoice? = nil,
            lineItems: Stripe.Quote.LineItems? = nil,
            number: String? = nil,
            onBehalfOf: Stripe.Expandable<Stripe.Account>? = nil,
            subscription: Stripe.Expandable<Stripe.Subscription>? = nil,
            subscriptionSchedule: Stripe.Expandable<Stripe.SubscriptionSchedule>? = nil,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>? = nil,
            transferData: Stripe.QuotesResourceTransferData? = nil
        ) {
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
            self.automaticTax = automaticTax
            self.collectionMethod = collectionMethod
            self.computed = computed
            self.created = created
            self.discounts = discounts
            self.expiresAt = expiresAt
            self.id = id
            self.invoiceSettings = invoiceSettings
            self.livemode = livemode
            self.metadata = metadata
            self.status = status
            self.statusTransitions = statusTransitions
            self.subscriptionData = subscriptionData
            self.totalDetails = totalDetails
            self.application = application
            self.applicationFeeAmount = applicationFeeAmount
            self.applicationFeePercent = applicationFeePercent
            self.currency = currency
            self.customer = customer
            self.customerAccount = customerAccount
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.footer = footer
            self.fromQuote = fromQuote
            self.header = header
            self.invoice = invoice
            self.lineItems = lineItems
            self.number = number
            self.onBehalfOf = onBehalfOf
            self.subscription = subscription
            self.subscriptionSchedule = subscriptionSchedule
            self.testClock = testClock
            self.transferData = transferData
            self.object = .quote
        }

        private init(
            amountSubtotal: Int64,
            amountTotal: Int64,
            automaticTax: Stripe.QuotesResourceAutomaticTax,
            collectionMethod: Stripe.Quote.CollectionMethod,
            computed: Stripe.QuotesResourceComputed,
            created: Int64,
            discounts: [Stripe.Expandable<Stripe.Discount>],
            expiresAt: Int64,
            id: String,
            invoiceSettings: Stripe.InvoiceSettingQuoteSetting,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.Quote.Object,
            status: Stripe.Quote.Status,
            statusTransitions: Stripe.QuotesResourceStatusTransitions,
            subscriptionData: Stripe.QuotesResourceSubscriptionDataSubscriptionData,
            totalDetails: Stripe.QuotesResourceTotalDetails,
            application: Stripe.Quote.Application?,
            applicationFeeAmount: Int64?,
            applicationFeePercent: Double?,
            currency: String?,
            customer: Stripe.Quote.Customer?,
            customerAccount: String?,
            defaultTaxRates: [Stripe.Expandable<Stripe.TaxRate>]?,
            description: String?,
            footer: String?,
            fromQuote: Stripe.QuotesResourceFromQuote?,
            header: String?,
            invoice: Stripe.Quote.Invoice?,
            lineItems: Stripe.Quote.LineItems?,
            number: String?,
            onBehalfOf: Stripe.Expandable<Stripe.Account>?,
            subscription: Stripe.Expandable<Stripe.Subscription>?,
            subscriptionSchedule: Stripe.Expandable<Stripe.SubscriptionSchedule>?,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?,
            transferData: Stripe.QuotesResourceTransferData?
        ) {
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
            self.automaticTax = automaticTax
            self.collectionMethod = collectionMethod
            self.computed = computed
            self.created = created
            self.discounts = discounts
            self.expiresAt = expiresAt
            self.id = id
            self.invoiceSettings = invoiceSettings
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.status = status
            self.statusTransitions = statusTransitions
            self.subscriptionData = subscriptionData
            self.totalDetails = totalDetails
            self.application = application
            self.applicationFeeAmount = applicationFeeAmount
            self.applicationFeePercent = applicationFeePercent
            self.currency = currency
            self.customer = customer
            self.customerAccount = customerAccount
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.footer = footer
            self.fromQuote = fromQuote
            self.header = header
            self.invoice = invoice
            self.lineItems = lineItems
            self.number = number
            self.onBehalfOf = onBehalfOf
            self.subscription = subscription
            self.subscriptionSchedule = subscriptionSchedule
            self.testClock = testClock
            self.transferData = transferData
        }
    }
}

extension Stripe.Quote.Application {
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

extension Stripe.Quote.CollectionMethod {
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

extension Stripe.Quote.Customer {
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

extension Stripe.Quote.Invoice {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("invoice") { return .deletedInvoice(try Stripe.DeletedInvoice.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("invoice") { return .invoice(try Stripe.Invoice.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .invoice(let value): try Stripe.Invoice.coder.json(value)
                case .deletedInvoice(let value): try Stripe.DeletedInvoice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Quote.LineItems.Object {
    public var description: String { rawValue }
}

extension Stripe.Quote.LineItems {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.Quote.Object {
    public var description: String { rawValue }
}

extension Stripe.Quote.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "canceled": .canceled
            case "draft": .draft
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .canceled: "canceled"
        case .draft: "draft"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension Stripe.Quote {
    public enum Application: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case application(Stripe.Application)
        indirect case deletedApplication(Stripe.DeletedApplication)
        case other(JSON)
    }
}

extension Stripe.Quote {
    public enum CollectionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargeAutomatically
        case sendInvoice
        case other(String)
    }
}

extension Stripe.Quote {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.Quote {
    public enum Invoice: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case invoice(Stripe.Invoice)
        indirect case deletedInvoice(Stripe.DeletedInvoice)
        case other(JSON)
    }
}

extension Stripe.Quote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Item]
        public var hasMore: Bool
        public let object: Stripe.Quote.LineItems.Object
        public var url: String

        public init(data: [Stripe.Item], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Item], hasMore: Bool, object: Stripe.Quote.LineItems.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.Quote {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case quote
    }
}

extension Stripe.Quote {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case canceled
        case draft
        case open
        case other(String)
    }
}
