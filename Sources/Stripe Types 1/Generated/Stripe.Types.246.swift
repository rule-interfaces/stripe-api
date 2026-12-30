public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPrivatePaymentMethodsKonbiniDetailsResourceStore: Hashable, Sendable, JSON.Coded {
        public var chain: Stripe.PaymentFlowsPrivatePaymentMethodsKonbiniDetailsResourceStore.Chain?

        public init(chain: Stripe.PaymentFlowsPrivatePaymentMethodsKonbiniDetailsResourceStore.Chain? = nil) {
            self.chain = chain
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsKonbiniDetailsResourceStore.Chain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "familymart": .familymart
            case "lawson": .lawson
            case "ministop": .ministop
            case "seicomart": .seicomart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .familymart: "familymart"
        case .lawson: "lawson"
        case .ministop: "ministop"
        case .seicomart: "seicomart"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsKonbiniDetailsResourceStore {
    public enum Chain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case familymart
        case lawson
        case ministop
        case seicomart
        case other(String)
    }
}
