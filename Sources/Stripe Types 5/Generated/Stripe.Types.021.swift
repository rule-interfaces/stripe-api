public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxSettings: Hashable, Sendable, JSON.Coded {
        public var defaults: Stripe.TaxProductResourceTaxSettingsDefaults
        public var livemode: Bool
        public let object: Stripe.TaxSettings.Object
        public var status: Stripe.TaxSettings.Status
        public var statusDetails: Stripe.TaxProductResourceTaxSettingsStatusDetails
        public var headOffice: Stripe.TaxProductResourceTaxSettingsHeadOffice?

        public init(
            defaults: Stripe.TaxProductResourceTaxSettingsDefaults,
            livemode: Bool,
            status: Stripe.TaxSettings.Status,
            statusDetails: Stripe.TaxProductResourceTaxSettingsStatusDetails,
            headOffice: Stripe.TaxProductResourceTaxSettingsHeadOffice? = nil
        ) {
            self.defaults = defaults
            self.livemode = livemode
            self.status = status
            self.statusDetails = statusDetails
            self.headOffice = headOffice
            self.object = .taxSettings
        }

        private init(
            defaults: Stripe.TaxProductResourceTaxSettingsDefaults,
            livemode: Bool,
            object: Stripe.TaxSettings.Object,
            status: Stripe.TaxSettings.Status,
            statusDetails: Stripe.TaxProductResourceTaxSettingsStatusDetails,
            headOffice: Stripe.TaxProductResourceTaxSettingsHeadOffice?
        ) {
            self.defaults = defaults
            self.livemode = livemode
            self.object = object
            self.status = status
            self.statusDetails = statusDetails
            self.headOffice = headOffice
        }
    }
}

extension Stripe.TaxSettings.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxSettings.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxSettings {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxSettings = "tax.settings"
    }
}

extension Stripe.TaxSettings {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case other(String)
    }
}
