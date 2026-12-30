public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceFutureUsage: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.ThreeDSecureStandaloneResourceFutureUsage.TypeValue
        public var installment: Stripe.ThreeDSecureStandaloneResourceInstallment?
        public var recurring: Stripe.ThreeDSecureStandaloneResourceRecurring?

        public init(
            type: Stripe.ThreeDSecureStandaloneResourceFutureUsage.TypeValue,
            installment: Stripe.ThreeDSecureStandaloneResourceInstallment? = nil,
            recurring: Stripe.ThreeDSecureStandaloneResourceRecurring? = nil
        ) {
            self.type = type
            self.installment = installment
            self.recurring = recurring
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceFutureUsage.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card_on_file": .cardOnFile
            case "installment": .installment
            case "recurring": .recurring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardOnFile: "card_on_file"
        case .installment: "installment"
        case .recurring: "recurring"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceFutureUsage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardOnFile
        case installment
        case recurring
        case other(String)
    }
}
