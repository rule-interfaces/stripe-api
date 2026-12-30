public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceCollectInputsAction: Hashable, Sendable, JSON.Coded {
        public var inputs: [Stripe.TerminalReaderReaderResourceInput]
        public var metadata: [String: String]?

        public init(inputs: [Stripe.TerminalReaderReaderResourceInput], metadata: [String: String]? = nil) {
            self.inputs = inputs
            self.metadata = metadata
        }
    }
}
