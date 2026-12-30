public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceSelection: Hashable, Sendable, JSON.Coded {
        public var choices: [Stripe.TerminalReaderReaderResourceChoice]
        public var id: String?
        public var text: String?

        public init(choices: [Stripe.TerminalReaderReaderResourceChoice], id: String? = nil, text: String? = nil) {
            self.choices = choices
            self.id = id
            self.text = text
        }
    }
}
