public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceInput: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TerminalReaderReaderResourceInput.TypeValue
        public var customText: Stripe.TerminalReaderReaderResourceCustomText?
        public var email: Stripe.TerminalReaderReaderResourceEmail?
        public var numeric: Stripe.TerminalReaderReaderResourceNumeric?
        public var phone: Stripe.TerminalReaderReaderResourcePhone?
        public var required: Bool?
        public var selection: Stripe.TerminalReaderReaderResourceSelection?
        public var signature: Stripe.TerminalReaderReaderResourceSignature?
        public var skipped: Bool?
        public var text: Stripe.TerminalReaderReaderResourceText?
        public var toggles: [Stripe.TerminalReaderReaderResourceToggle]?

        public init(
            type: Stripe.TerminalReaderReaderResourceInput.TypeValue,
            customText: Stripe.TerminalReaderReaderResourceCustomText? = nil,
            email: Stripe.TerminalReaderReaderResourceEmail? = nil,
            numeric: Stripe.TerminalReaderReaderResourceNumeric? = nil,
            phone: Stripe.TerminalReaderReaderResourcePhone? = nil,
            required: Bool? = nil,
            selection: Stripe.TerminalReaderReaderResourceSelection? = nil,
            signature: Stripe.TerminalReaderReaderResourceSignature? = nil,
            skipped: Bool? = nil,
            text: Stripe.TerminalReaderReaderResourceText? = nil,
            toggles: [Stripe.TerminalReaderReaderResourceToggle]? = nil
        ) {
            self.type = type
            self.customText = customText
            self.email = email
            self.numeric = numeric
            self.phone = phone
            self.required = required
            self.selection = selection
            self.signature = signature
            self.skipped = skipped
            self.text = text
            self.toggles = toggles
        }
    }
}

extension Stripe.TerminalReaderReaderResourceInput.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "numeric": .numeric
            case "phone": .phone
            case "selection": .selection
            case "signature": .signature
            case "text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .numeric: "numeric"
        case .phone: "phone"
        case .selection: "selection"
        case .signature: "signature"
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalReaderReaderResourceInput {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case numeric
        case phone
        case selection
        case signature
        case text
        case other(String)
    }
}
