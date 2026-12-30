public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsBankAccountNetworks: Hashable, Sendable, JSON.Coded {
        public var supported: [Stripe.UsBankAccountNetworks.Supported]
        public var preferred: String?

        public init(supported: [Stripe.UsBankAccountNetworks.Supported], preferred: String? = nil) {
            self.supported = supported
            self.preferred = preferred
        }
    }
}

extension Stripe.UsBankAccountNetworks.Supported {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "us_domestic_wire": .usDomesticWire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .usDomesticWire: "us_domestic_wire"
        case .other(let value): value
        }
    }
}

extension Stripe.UsBankAccountNetworks {
    public enum Supported: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case usDomesticWire
        case other(String)
    }
}
