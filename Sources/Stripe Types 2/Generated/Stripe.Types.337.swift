public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsTrialsResourceEndBehavior: Hashable, Sendable, JSON.Coded {
        public var missingPaymentMethod: Stripe.SubscriptionsTrialsResourceEndBehavior.MissingPaymentMethod

        public init(missingPaymentMethod: Stripe.SubscriptionsTrialsResourceEndBehavior.MissingPaymentMethod) {
            self.missingPaymentMethod = missingPaymentMethod
        }
    }
}

extension Stripe.SubscriptionsTrialsResourceEndBehavior.MissingPaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cancel": .cancel
            case "create_invoice": .createInvoice
            case "pause": .pause
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancel: "cancel"
        case .createInvoice: "create_invoice"
        case .pause: "pause"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionsTrialsResourceEndBehavior {
    public enum MissingPaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancel
        case createInvoice
        case pause
        case other(String)
    }
}
