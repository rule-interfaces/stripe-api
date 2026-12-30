public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourceDefaultSettings: Hashable, Sendable, JSON.Coded {
        public var billingCycleAnchor: Stripe.SubscriptionSchedulesResourceDefaultSettings.BillingCycleAnchor
        public var invoiceSettings: Stripe.InvoiceSettingSubscriptionScheduleSetting
        public var applicationFeePercent: Double?
        public var automaticTax: Stripe.SubscriptionSchedulesResourceDefaultSettingsAutomaticTax?
        public var billingThresholds: Stripe.SubscriptionBillingThresholds?
        public var collectionMethod: Stripe.SubscriptionSchedulesResourceDefaultSettings.CollectionMethod?
        public var defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>?
        public var description: String?
        public var onBehalfOf: Stripe.Expandable<Stripe.Account>?
        public var transferData: Stripe.SubscriptionTransferData?

        public init(
            billingCycleAnchor: Stripe.SubscriptionSchedulesResourceDefaultSettings.BillingCycleAnchor,
            invoiceSettings: Stripe.InvoiceSettingSubscriptionScheduleSetting,
            applicationFeePercent: Double? = nil,
            automaticTax: Stripe.SubscriptionSchedulesResourceDefaultSettingsAutomaticTax? = nil,
            billingThresholds: Stripe.SubscriptionBillingThresholds? = nil,
            collectionMethod: Stripe.SubscriptionSchedulesResourceDefaultSettings.CollectionMethod? = nil,
            defaultPaymentMethod: Stripe.Expandable<Stripe.PaymentMethod>? = nil,
            description: String? = nil,
            onBehalfOf: Stripe.Expandable<Stripe.Account>? = nil,
            transferData: Stripe.SubscriptionTransferData? = nil
        ) {
            self.billingCycleAnchor = billingCycleAnchor
            self.invoiceSettings = invoiceSettings
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingThresholds = billingThresholds
            self.collectionMethod = collectionMethod
            self.defaultPaymentMethod = defaultPaymentMethod
            self.description = description
            self.onBehalfOf = onBehalfOf
            self.transferData = transferData
        }
    }
}

extension Stripe.SubscriptionSchedulesResourceDefaultSettings.BillingCycleAnchor {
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

extension Stripe.SubscriptionSchedulesResourceDefaultSettings.CollectionMethod {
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

extension Stripe.SubscriptionSchedulesResourceDefaultSettings {
    public enum BillingCycleAnchor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case phaseStart
        case other(String)
    }
}

extension Stripe.SubscriptionSchedulesResourceDefaultSettings {
    public enum CollectionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargeAutomatically
        case sendInvoice
        case other(String)
    }
}
