public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulePhaseConfiguration: Hashable, Sendable, JSON.Coded {
        public var addInvoiceItems: [Stripe.SubscriptionScheduleAddInvoiceItem]
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var discounts: [Stripe.StackableDiscountWithDiscountSettingsAndDiscountEnd]
        public var endDate: Int64
        public var items: [Stripe.SubscriptionScheduleConfigurationItem]
        public var prorationBehavior: Stripe.SubscriptionSchedulePhaseConfiguration.ProrationBehavior
        public var startDate: Int64
        public var applicationFeePercent: Double?
        public var automaticTax: Stripe.SchedulesPhaseAutomaticTax?
        public var billingCycleAnchor: Stripe.SubscriptionSchedulePhaseConfiguration.BillingCycleAnchor?
        public var billingThresholds: Stripe.SubscriptionBillingThresholds?
        public var collectionMethod: Stripe.SubscriptionSchedulePhaseConfiguration.CollectionMethod?
        public var defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?
        public var defaultTaxRates: [Stripe.TaxRate]?
        public var description: String?
        public var invoiceSettings: Stripe.InvoiceSettingSubscriptionSchedulePhaseSetting?
        public var metadata: [String: String]?
        public var onBehalfOf: Stripe.Expandable<Stripe.Account>?
        public var transferData: Stripe.SubscriptionTransferData?
        public var trial: Bool?
        public var trialEnd: Int64?

        public init(
            addInvoiceItems: [Stripe.SubscriptionScheduleAddInvoiceItem],
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            discounts: [Stripe.StackableDiscountWithDiscountSettingsAndDiscountEnd],
            endDate: Int64,
            items: [Stripe.SubscriptionScheduleConfigurationItem],
            prorationBehavior: Stripe.SubscriptionSchedulePhaseConfiguration.ProrationBehavior,
            startDate: Int64,
            applicationFeePercent: Double? = nil,
            automaticTax: Stripe.SchedulesPhaseAutomaticTax? = nil,
            billingCycleAnchor: Stripe.SubscriptionSchedulePhaseConfiguration.BillingCycleAnchor? = nil,
            billingThresholds: Stripe.SubscriptionBillingThresholds? = nil,
            collectionMethod: Stripe.SubscriptionSchedulePhaseConfiguration.CollectionMethod? = nil,
            defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>? = nil,
            defaultTaxRates: [Stripe.TaxRate]? = nil,
            description: String? = nil,
            invoiceSettings: Stripe.InvoiceSettingSubscriptionSchedulePhaseSetting? = nil,
            metadata: [String: String]? = nil,
            onBehalfOf: Stripe.Expandable<Stripe.Account>? = nil,
            transferData: Stripe.SubscriptionTransferData? = nil,
            trial: Bool? = nil,
            trialEnd: Int64? = nil
        ) {
            self.addInvoiceItems = addInvoiceItems
            self.currency = currency
            self.discounts = discounts
            self.endDate = endDate
            self.items = items
            self.prorationBehavior = prorationBehavior
            self.startDate = startDate
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingCycleAnchor = billingCycleAnchor
            self.billingThresholds = billingThresholds
            self.collectionMethod = collectionMethod
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.transferData = transferData
            self.trial = trial
            self.trialEnd = trialEnd
        }
    }
}

extension Stripe.SubscriptionSchedulePhaseConfiguration.BillingCycleAnchor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "phase_start": .phaseStart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .phaseStart: "phase_start"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulePhaseConfiguration.CollectionMethod {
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

extension Stripe.SubscriptionSchedulePhaseConfiguration.ProrationBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always_invoice": .alwaysInvoice
            case "create_prorations": .createProrations
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alwaysInvoice: "always_invoice"
        case .createProrations: "create_prorations"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulePhaseConfiguration {
    public enum BillingCycleAnchor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case phaseStart
        case other(String)
    }
}

extension Stripe.SubscriptionSchedulePhaseConfiguration {
    public enum CollectionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargeAutomatically
        case sendInvoice
        case other(String)
    }
}

extension Stripe.SubscriptionSchedulePhaseConfiguration {
    public enum ProrationBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alwaysInvoice
        case createProrations
        case none
        case other(String)
    }
}
