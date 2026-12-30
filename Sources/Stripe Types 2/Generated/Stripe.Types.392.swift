public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceCustomText: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var skipButton: String?
        public var submitButton: String?
        public var title: String?

        public init(description: String? = nil, skipButton: String? = nil, submitButton: String? = nil, title: String? = nil) {
            self.description = description
            self.skipButton = skipButton
            self.submitButton = submitButton
            self.title = title
        }
    }
}
