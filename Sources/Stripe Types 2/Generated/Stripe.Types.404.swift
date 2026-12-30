public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceChoice: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var id: String?
        public var style: Stripe.TerminalReaderReaderResourceChoice.Style?

        public init(text: String, id: String? = nil, style: Stripe.TerminalReaderReaderResourceChoice.Style? = nil) {
            self.text = text
            self.id = id
            self.style = style
        }
    }
}

extension Stripe.TerminalReaderReaderResourceChoice.Style {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "primary": .primary
            case "secondary": .secondary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .primary: "primary"
        case .secondary: "secondary"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalReaderReaderResourceChoice {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case primary
        case secondary
        case other(String)
    }
}
