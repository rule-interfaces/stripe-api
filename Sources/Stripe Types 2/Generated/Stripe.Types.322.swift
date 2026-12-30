public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodKonbiniDetailsResourceStore: Hashable, Sendable, JSON.Coded {
        public var chain: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodKonbiniDetailsResourceStore.Chain?

        public init(chain: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodKonbiniDetailsResourceStore.Chain? = nil) {
            self.chain = chain
        }
    }
}

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodKonbiniDetailsResourceStore.Chain {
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

extension Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodKonbiniDetailsResourceStore {
    public enum Chain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case familymart
        case lawson
        case ministop
        case seicomart
        case other(String)
    }
}
