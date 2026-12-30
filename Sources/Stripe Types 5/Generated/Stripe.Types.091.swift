public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDomainResourcePaymentMethodStatus: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.PaymentMethodDomainResourcePaymentMethodStatus.Status
        public var statusDetails: Stripe.PaymentMethodDomainResourcePaymentMethodStatusDetails?

        public init(status: Stripe.PaymentMethodDomainResourcePaymentMethodStatus.Status, statusDetails: Stripe.PaymentMethodDomainResourcePaymentMethodStatusDetails? = nil) {
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.PaymentMethodDomainResourcePaymentMethodStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodDomainResourcePaymentMethodStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
