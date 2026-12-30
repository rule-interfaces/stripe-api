public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceToggle: Hashable, Sendable, JSON.Coded {
        public var defaultValue: Stripe.TerminalReaderReaderResourceToggle.DefaultValue?
        public var description: String?
        public var title: String?
        public var value: Stripe.TerminalReaderReaderResourceToggle.Value?

        public init(
            defaultValue: Stripe.TerminalReaderReaderResourceToggle.DefaultValue? = nil,
            description: String? = nil,
            title: String? = nil,
            value: Stripe.TerminalReaderReaderResourceToggle.Value? = nil
        ) {
            self.defaultValue = defaultValue
            self.description = description
            self.title = title
            self.value = value
        }
    }
}

extension Stripe.TerminalReaderReaderResourceToggle.DefaultValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalReaderReaderResourceToggle.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalReaderReaderResourceToggle {
    public enum DefaultValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Stripe.TerminalReaderReaderResourceToggle {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
