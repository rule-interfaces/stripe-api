public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceLinkAccountSessionManualEntry: Hashable, Sendable, JSON.Coded {
        public var mode: Stripe.BankConnectionsResourceLinkAccountSessionManualEntry.Mode?

        public init(mode: Stripe.BankConnectionsResourceLinkAccountSessionManualEntry.Mode? = nil) {
            self.mode = mode
        }
    }
}

extension Stripe.BankConnectionsResourceLinkAccountSessionManualEntry.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Stripe.BankConnectionsResourceLinkAccountSessionManualEntry {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case disabled
        case other(String)
    }
}
