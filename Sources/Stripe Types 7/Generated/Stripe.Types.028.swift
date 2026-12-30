public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoice: Hashable, Sendable, JSON.Coded {
        public var amountDue: Int64
        public var amountPaid: Int64
        public var amountRemaining: Int64
        public var amountShipping: Int64
        public var attemptCount: Int64
        public var attempted: Bool
        public var automaticTax: Stripe.AutomaticTax
        public var collectionMethod: Stripe.Invoice.CollectionMethod
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var customer: Stripe.Invoice.Customer
        public var defaultTaxRates: [Stripe.TaxRate]
        public var discounts: [Stripe.Invoice.Discounts]
        public var id: String
        public var issuer: Stripe.ConnectAccountReference
        public var lines: Stripe.Invoice.Lines
        public var livemode: Bool
        public let object: Stripe.Invoice.Object
        public var paymentSettings: Stripe.InvoicesPaymentSettings
        public var periodEnd: Int64
        public var periodStart: Int64
        public var postPaymentCreditNotesAmount: Int64
        public var prePaymentCreditNotesAmount: Int64
        public var startingBalance: Int64
        public var statusTransitions: Stripe.InvoicesResourceStatusTransitions
        public var subtotal: Int64
        public var total: Int64
        public var accountCountry: String?
        public var accountName: String?
        public var accountTaxIds: [Stripe.Invoice.AccountTaxIds]?
        public var amountOverpaid: Int64?
        public var amountPaidOffStripe: Int64?
        public var application: Stripe.Invoice.Application?
        public var autoAdvance: Bool?
        public var automaticallyFinalizesAt: Int64?
        public var billingReason: Stripe.Invoice.BillingReason?
        public var confirmationSecret: Stripe.InvoicesResourceConfirmationSecret?
        public var customFields: [Stripe.InvoiceSettingCustomField]?
        public var customerAccount: String?
        public var customerAddress: Stripe.Address?
        public var customerEmail: String?
        public var customerName: String?
        public var customerPhone: String?
        public var customerShipping: Stripe.Shipping?
        public var customerTaxExempt: Stripe.Invoice.CustomerTaxExempt?
        public var customerTaxIds: [Stripe.InvoicesResourceInvoiceTaxId]?
        public var defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?
        public var defaultSource: Stripe.Invoice.DefaultSource?
        public var description: String?
        public var dueDate: Int64?
        public var effectiveAt: Int64?
        public var endingBalance: Int64?
        public var footer: String?
        public var fromInvoice: Stripe.InvoicesResourceFromInvoice?
        public var hostedInvoiceUrl: String?
        public var invoicePdf: String?
        public var lastFinalizationError: Stripe.ApiErrors?
        public var latestRevision: Stripe.Expandable<Stripe.Invoice>?
        public var metadata: [String: String]?
        public var nextPaymentAttempt: Int64?
        public var number: String?
        public var onBehalfOf: Stripe.Expandable<Stripe.Account>?
        public var parent: Stripe.BillingBillResourceInvoicingParentsInvoiceParent?
        public var payments: Stripe.Invoice.Payments?
        public var receiptNumber: String?
        public var rendering: Stripe.InvoicesResourceInvoiceRendering?
        public var shippingCost: Stripe.InvoicesResourceShippingCost?
        public var shippingDetails: Stripe.Shipping?
        public var statementDescriptor: String?
        public var status: Stripe.Invoice.Status?
        public var statusDetails: Stripe.InvoicesResourceStatusDetails?
        public var subtotalExcludingTax: Int64?
        public var testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?
        public var thresholdReason: Stripe.InvoiceThresholdReason?
        public var totalDiscountAmounts: [Stripe.DiscountsResourceDiscountAmount]?
        public var totalExcludingTax: Int64?
        public var totalPretaxCreditAmounts: [Stripe.InvoicesResourcePretaxCreditAmount]?
        public var totalTaxes: [Stripe.BillingBillResourceInvoicingTaxesTax]?
        public var webhooksDeliveredAt: Int64?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?

        @inline(never)
        public init(
            amountDue: Int64,
            amountPaid: Int64,
            amountRemaining: Int64,
            amountShipping: Int64,
            attemptCount: Int64,
            attempted: Bool,
            automaticTax: Stripe.AutomaticTax,
            collectionMethod: Stripe.Invoice.CollectionMethod,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customer: Stripe.Invoice.Customer,
            defaultTaxRates: [Stripe.TaxRate],
            discounts: [Stripe.Invoice.Discounts],
            id: String,
            issuer: Stripe.ConnectAccountReference,
            lines: Stripe.Invoice.Lines,
            livemode: Bool,
            paymentSettings: Stripe.InvoicesPaymentSettings,
            periodEnd: Int64,
            periodStart: Int64,
            postPaymentCreditNotesAmount: Int64,
            prePaymentCreditNotesAmount: Int64,
            startingBalance: Int64,
            statusTransitions: Stripe.InvoicesResourceStatusTransitions,
            subtotal: Int64,
            total: Int64,
            accountCountry: String? = nil,
            accountName: String? = nil,
            accountTaxIds: [Stripe.Invoice.AccountTaxIds]? = nil,
            amountOverpaid: Int64? = nil,
            amountPaidOffStripe: Int64? = nil,
            application: Stripe.Invoice.Application? = nil,
            autoAdvance: Bool? = nil,
            automaticallyFinalizesAt: Int64? = nil,
            billingReason: Stripe.Invoice.BillingReason? = nil,
            confirmationSecret: Stripe.InvoicesResourceConfirmationSecret? = nil,
            customFields: [Stripe.InvoiceSettingCustomField]? = nil,
            customerAccount: String? = nil,
            customerAddress: Stripe.Address? = nil,
            customerEmail: String? = nil,
            customerName: String? = nil,
            customerPhone: String? = nil,
            customerShipping: Stripe.Shipping? = nil,
            customerTaxExempt: Stripe.Invoice.CustomerTaxExempt? = nil,
            customerTaxIds: [Stripe.InvoicesResourceInvoiceTaxId]? = nil,
            defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>? = nil,
            defaultSource: Stripe.Invoice.DefaultSource? = nil,
            description: String? = nil,
            dueDate: Int64? = nil,
            effectiveAt: Int64? = nil,
            endingBalance: Int64? = nil,
            footer: String? = nil,
            fromInvoice: Stripe.InvoicesResourceFromInvoice? = nil,
            hostedInvoiceUrl: String? = nil,
            invoicePdf: String? = nil,
            lastFinalizationError: Stripe.ApiErrors? = nil,
            latestRevision: Stripe.Expandable<Stripe.Invoice>? = nil,
            metadata: [String: String]? = nil,
            nextPaymentAttempt: Int64? = nil,
            number: String? = nil,
            onBehalfOf: Stripe.Expandable<Stripe.Account>? = nil,
            parent: Stripe.BillingBillResourceInvoicingParentsInvoiceParent? = nil,
            payments: Stripe.Invoice.Payments? = nil,
            receiptNumber: String? = nil,
            rendering: Stripe.InvoicesResourceInvoiceRendering? = nil,
            shippingCost: Stripe.InvoicesResourceShippingCost? = nil,
            shippingDetails: Stripe.Shipping? = nil,
            statementDescriptor: String? = nil,
            status: Stripe.Invoice.Status? = nil,
            statusDetails: Stripe.InvoicesResourceStatusDetails? = nil,
            subtotalExcludingTax: Int64? = nil,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>? = nil,
            thresholdReason: Stripe.InvoiceThresholdReason? = nil,
            totalDiscountAmounts: [Stripe.DiscountsResourceDiscountAmount]? = nil,
            totalExcludingTax: Int64? = nil,
            totalPretaxCreditAmounts: [Stripe.InvoicesResourcePretaxCreditAmount]? = nil,
            totalTaxes: [Stripe.BillingBillResourceInvoicingTaxesTax]? = nil,
            webhooksDeliveredAt: Int64? = nil,
            subscription: Stripe.Expandable<Stripe.Subscription>? = nil
        ) {
            self.amountDue = amountDue
            self.amountPaid = amountPaid
            self.amountRemaining = amountRemaining
            self.amountShipping = amountShipping
            self.attemptCount = attemptCount
            self.attempted = attempted
            self.automaticTax = automaticTax
            self.collectionMethod = collectionMethod
            self.created = created
            self.currency = currency
            self.customer = customer
            self.defaultTaxRates = defaultTaxRates
            self.discounts = discounts
            self.id = id
            self.issuer = issuer
            self.lines = lines
            self.livemode = livemode
            self.paymentSettings = paymentSettings
            self.periodEnd = periodEnd
            self.periodStart = periodStart
            self.postPaymentCreditNotesAmount = postPaymentCreditNotesAmount
            self.prePaymentCreditNotesAmount = prePaymentCreditNotesAmount
            self.startingBalance = startingBalance
            self.statusTransitions = statusTransitions
            self.subtotal = subtotal
            self.total = total
            self.accountCountry = accountCountry
            self.accountName = accountName
            self.accountTaxIds = accountTaxIds
            self.amountOverpaid = amountOverpaid
            self.amountPaidOffStripe = amountPaidOffStripe
            self.application = application
            self.autoAdvance = autoAdvance
            self.automaticallyFinalizesAt = automaticallyFinalizesAt
            self.billingReason = billingReason
            self.confirmationSecret = confirmationSecret
            self.customFields = customFields
            self.customerAccount = customerAccount
            self.customerAddress = customerAddress
            self.customerEmail = customerEmail
            self.customerName = customerName
            self.customerPhone = customerPhone
            self.customerShipping = customerShipping
            self.customerTaxExempt = customerTaxExempt
            self.customerTaxIds = customerTaxIds
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultSource = defaultSource
            self.description = description
            self.dueDate = dueDate
            self.effectiveAt = effectiveAt
            self.endingBalance = endingBalance
            self.footer = footer
            self.fromInvoice = fromInvoice
            self.hostedInvoiceUrl = hostedInvoiceUrl
            self.invoicePdf = invoicePdf
            self.lastFinalizationError = lastFinalizationError
            self.latestRevision = latestRevision
            self.metadata = metadata
            self.nextPaymentAttempt = nextPaymentAttempt
            self.number = number
            self.onBehalfOf = onBehalfOf
            self.parent = parent
            self.payments = payments
            self.receiptNumber = receiptNumber
            self.rendering = rendering
            self.shippingCost = shippingCost
            self.shippingDetails = shippingDetails
            self.statementDescriptor = statementDescriptor
            self.status = status
            self.statusDetails = statusDetails
            self.subtotalExcludingTax = subtotalExcludingTax
            self.testClock = testClock
            self.thresholdReason = thresholdReason
            self.totalDiscountAmounts = totalDiscountAmounts
            self.totalExcludingTax = totalExcludingTax
            self.totalPretaxCreditAmounts = totalPretaxCreditAmounts
            self.totalTaxes = totalTaxes
            self.webhooksDeliveredAt = webhooksDeliveredAt
            self.subscription = subscription
            self.object = .invoice
        }

        private init(
            amountDue: Int64,
            amountPaid: Int64,
            amountRemaining: Int64,
            amountShipping: Int64,
            attemptCount: Int64,
            attempted: Bool,
            automaticTax: Stripe.AutomaticTax,
            collectionMethod: Stripe.Invoice.CollectionMethod,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customer: Stripe.Invoice.Customer,
            defaultTaxRates: [Stripe.TaxRate],
            discounts: [Stripe.Invoice.Discounts],
            id: String,
            issuer: Stripe.ConnectAccountReference,
            lines: Stripe.Invoice.Lines,
            livemode: Bool,
            object: Stripe.Invoice.Object,
            paymentSettings: Stripe.InvoicesPaymentSettings,
            periodEnd: Int64,
            periodStart: Int64,
            postPaymentCreditNotesAmount: Int64,
            prePaymentCreditNotesAmount: Int64,
            startingBalance: Int64,
            statusTransitions: Stripe.InvoicesResourceStatusTransitions,
            subtotal: Int64,
            total: Int64,
            accountCountry: String?,
            accountName: String?,
            accountTaxIds: [Stripe.Invoice.AccountTaxIds]?,
            amountOverpaid: Int64?,
            amountPaidOffStripe: Int64?,
            application: Stripe.Invoice.Application?,
            autoAdvance: Bool?,
            automaticallyFinalizesAt: Int64?,
            billingReason: Stripe.Invoice.BillingReason?,
            confirmationSecret: Stripe.InvoicesResourceConfirmationSecret?,
            customFields: [Stripe.InvoiceSettingCustomField]?,
            customerAccount: String?,
            customerAddress: Stripe.Address?,
            customerEmail: String?,
            customerName: String?,
            customerPhone: String?,
            customerShipping: Stripe.Shipping?,
            customerTaxExempt: Stripe.Invoice.CustomerTaxExempt?,
            customerTaxIds: [Stripe.InvoicesResourceInvoiceTaxId]?,
            defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?,
            defaultSource: Stripe.Invoice.DefaultSource?,
            description: String?,
            dueDate: Int64?,
            effectiveAt: Int64?,
            endingBalance: Int64?,
            footer: String?,
            fromInvoice: Stripe.InvoicesResourceFromInvoice?,
            hostedInvoiceUrl: String?,
            invoicePdf: String?,
            lastFinalizationError: Stripe.ApiErrors?,
            latestRevision: Stripe.Expandable<Stripe.Invoice>?,
            metadata: [String: String]?,
            nextPaymentAttempt: Int64?,
            number: String?,
            onBehalfOf: Stripe.Expandable<Stripe.Account>?,
            parent: Stripe.BillingBillResourceInvoicingParentsInvoiceParent?,
            payments: Stripe.Invoice.Payments?,
            receiptNumber: String?,
            rendering: Stripe.InvoicesResourceInvoiceRendering?,
            shippingCost: Stripe.InvoicesResourceShippingCost?,
            shippingDetails: Stripe.Shipping?,
            statementDescriptor: String?,
            status: Stripe.Invoice.Status?,
            statusDetails: Stripe.InvoicesResourceStatusDetails?,
            subtotalExcludingTax: Int64?,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?,
            thresholdReason: Stripe.InvoiceThresholdReason?,
            totalDiscountAmounts: [Stripe.DiscountsResourceDiscountAmount]?,
            totalExcludingTax: Int64?,
            totalPretaxCreditAmounts: [Stripe.InvoicesResourcePretaxCreditAmount]?,
            totalTaxes: [Stripe.BillingBillResourceInvoicingTaxesTax]?,
            webhooksDeliveredAt: Int64?,
            subscription: Stripe.Expandable<Stripe.Subscription>?
        ) {
            self.amountDue = amountDue
            self.amountPaid = amountPaid
            self.amountRemaining = amountRemaining
            self.amountShipping = amountShipping
            self.attemptCount = attemptCount
            self.attempted = attempted
            self.automaticTax = automaticTax
            self.collectionMethod = collectionMethod
            self.created = created
            self.currency = currency
            self.customer = customer
            self.defaultTaxRates = defaultTaxRates
            self.discounts = discounts
            self.id = id
            self.issuer = issuer
            self.lines = lines
            self.livemode = livemode
            self.object = object
            self.paymentSettings = paymentSettings
            self.periodEnd = periodEnd
            self.periodStart = periodStart
            self.postPaymentCreditNotesAmount = postPaymentCreditNotesAmount
            self.prePaymentCreditNotesAmount = prePaymentCreditNotesAmount
            self.startingBalance = startingBalance
            self.statusTransitions = statusTransitions
            self.subtotal = subtotal
            self.total = total
            self.accountCountry = accountCountry
            self.accountName = accountName
            self.accountTaxIds = accountTaxIds
            self.amountOverpaid = amountOverpaid
            self.amountPaidOffStripe = amountPaidOffStripe
            self.application = application
            self.autoAdvance = autoAdvance
            self.automaticallyFinalizesAt = automaticallyFinalizesAt
            self.billingReason = billingReason
            self.confirmationSecret = confirmationSecret
            self.customFields = customFields
            self.customerAccount = customerAccount
            self.customerAddress = customerAddress
            self.customerEmail = customerEmail
            self.customerName = customerName
            self.customerPhone = customerPhone
            self.customerShipping = customerShipping
            self.customerTaxExempt = customerTaxExempt
            self.customerTaxIds = customerTaxIds
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultSource = defaultSource
            self.description = description
            self.dueDate = dueDate
            self.effectiveAt = effectiveAt
            self.endingBalance = endingBalance
            self.footer = footer
            self.fromInvoice = fromInvoice
            self.hostedInvoiceUrl = hostedInvoiceUrl
            self.invoicePdf = invoicePdf
            self.lastFinalizationError = lastFinalizationError
            self.latestRevision = latestRevision
            self.metadata = metadata
            self.nextPaymentAttempt = nextPaymentAttempt
            self.number = number
            self.onBehalfOf = onBehalfOf
            self.parent = parent
            self.payments = payments
            self.receiptNumber = receiptNumber
            self.rendering = rendering
            self.shippingCost = shippingCost
            self.shippingDetails = shippingDetails
            self.statementDescriptor = statementDescriptor
            self.status = status
            self.statusDetails = statusDetails
            self.subtotalExcludingTax = subtotalExcludingTax
            self.testClock = testClock
            self.thresholdReason = thresholdReason
            self.totalDiscountAmounts = totalDiscountAmounts
            self.totalExcludingTax = totalExcludingTax
            self.totalPretaxCreditAmounts = totalPretaxCreditAmounts
            self.totalTaxes = totalTaxes
            self.webhooksDeliveredAt = webhooksDeliveredAt
            self.subscription = subscription
        }
    }
}

extension Stripe.Invoice.AccountTaxIds {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("tax_id") { return .deletedTaxId(try Stripe.DeletedTaxId.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("tax_id") { return .taxId(try Stripe.TaxId.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .taxId(let value): try Stripe.TaxId.coder.json(value)
                case .deletedTaxId(let value): try Stripe.DeletedTaxId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Invoice.Application {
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

extension Stripe.Invoice.BillingReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic_pending_invoice_item_invoice": .automaticPendingInvoiceItemInvoice
            case "manual": .manual
            case "quote_accept": .quoteAccept
            case "subscription": .subscription
            case "subscription_create": .subscriptionCreate
            case "subscription_cycle": .subscriptionCycle
            case "subscription_threshold": .subscriptionThreshold
            case "subscription_update": .subscriptionUpdate
            case "upcoming": .upcoming
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automaticPendingInvoiceItemInvoice: "automatic_pending_invoice_item_invoice"
        case .manual: "manual"
        case .quoteAccept: "quote_accept"
        case .subscription: "subscription"
        case .subscriptionCreate: "subscription_create"
        case .subscriptionCycle: "subscription_cycle"
        case .subscriptionThreshold: "subscription_threshold"
        case .subscriptionUpdate: "subscription_update"
        case .upcoming: "upcoming"
        case .other(let value): value
        }
    }
}

extension Stripe.Invoice.CollectionMethod {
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

extension Stripe.Invoice.Customer {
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

extension Stripe.Invoice.CustomerTaxExempt {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exempt": .exempt
            case "none": .none
            case "reverse": .reverse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exempt: "exempt"
        case .none: "none"
        case .reverse: "reverse"
        case .other(let value): value
        }
    }
}

extension Stripe.Invoice.DefaultSource {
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

extension Stripe.Invoice.Discounts {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("discount") { return .deletedDiscount(try Stripe.DeletedDiscount.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("discount") { return .discount(try Stripe.Discount.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .discount(let value): try Stripe.Discount.coder.json(value)
                case .deletedDiscount(let value): try Stripe.DeletedDiscount.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Invoice.Lines.Object {
    public var description: String { rawValue }
}

extension Stripe.Invoice.Lines {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.Invoice.Object {
    public var description: String { rawValue }
}

extension Stripe.Invoice.Payments.Object {
    public var description: String { rawValue }
}

extension Stripe.Invoice.Payments {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.Invoice.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "open": .open
            case "paid": .paid
            case "uncollectible": .uncollectible
            case "void": .void
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .open: "open"
        case .paid: "paid"
        case .uncollectible: "uncollectible"
        case .void: "void"
        case .other(let value): value
        }
    }
}

extension Stripe.Invoice {
    public enum AccountTaxIds: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case taxId(Stripe.TaxId)
        indirect case deletedTaxId(Stripe.DeletedTaxId)
        case other(JSON)
    }
}

extension Stripe.Invoice {
    public enum Application: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case application(Stripe.Application)
        indirect case deletedApplication(Stripe.DeletedApplication)
        case other(JSON)
    }
}

extension Stripe.Invoice {
    public enum BillingReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automaticPendingInvoiceItemInvoice
        case manual
        case quoteAccept
        case subscription
        case subscriptionCreate
        case subscriptionCycle
        case subscriptionThreshold
        case subscriptionUpdate
        case upcoming
        case other(String)
    }
}

extension Stripe.Invoice {
    public enum CollectionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargeAutomatically
        case sendInvoice
        case other(String)
    }
}

extension Stripe.Invoice {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.Invoice {
    public enum CustomerTaxExempt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exempt
        case none
        case reverse
        case other(String)
    }
}

extension Stripe.Invoice {
    public enum DefaultSource: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case bankAccount(Stripe.BankAccount)
        indirect case card(Stripe.Card)
        indirect case source(Stripe.Source)
        case other(JSON)
    }
}

extension Stripe.Invoice {
    public enum Discounts: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case discount(Stripe.Discount)
        indirect case deletedDiscount(Stripe.DeletedDiscount)
        case other(JSON)
    }
}

extension Stripe.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lines: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.LineItem]
        public var hasMore: Bool
        public let object: Stripe.Invoice.Lines.Object
        public var url: String

        public init(data: [Stripe.LineItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.LineItem], hasMore: Bool, object: Stripe.Invoice.Lines.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.Invoice {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invoice
    }
}

extension Stripe.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payments: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.InvoicePayment]
        public var hasMore: Bool
        public let object: Stripe.Invoice.Payments.Object
        public var url: String

        public init(data: [Stripe.InvoicePayment], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.InvoicePayment], hasMore: Bool, object: Stripe.Invoice.Payments.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.Invoice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case open
        case paid
        case uncollectible
        case void
        case other(String)
    }
}
