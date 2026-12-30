public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountInvoicesSettings: Hashable, Sendable, JSON.Coded {
        public var defaultAccountTaxIds: [Stripe.Expandable<Stripe.TaxId>]?
        public var hostedPaymentMethodSave: Stripe.AccountInvoicesSettings.HostedPaymentMethodSave?

        public init(defaultAccountTaxIds: [Stripe.Expandable<Stripe.TaxId>]? = nil, hostedPaymentMethodSave: Stripe.AccountInvoicesSettings.HostedPaymentMethodSave? = nil) {
            self.defaultAccountTaxIds = defaultAccountTaxIds
            self.hostedPaymentMethodSave = hostedPaymentMethodSave
        }
    }
}

extension Stripe.AccountInvoicesSettings.HostedPaymentMethodSave {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "never": .never
            case "offer": .offer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .never: "never"
        case .offer: "offer"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountInvoicesSettings {
    public enum HostedPaymentMethodSave: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case offer
        case other(String)
    }
}
