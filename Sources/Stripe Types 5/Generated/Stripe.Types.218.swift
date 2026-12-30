public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourcePrintContent: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.TerminalReaderReaderResourcePrintContent.TypeValue
        public var image: Stripe.TerminalReaderReaderResourceFileMetadata?

        public init(image: Stripe.TerminalReaderReaderResourceFileMetadata? = nil) {
            self.image = image
            self.type = .image
        }

        private init(type: Stripe.TerminalReaderReaderResourcePrintContent.TypeValue, image: Stripe.TerminalReaderReaderResourceFileMetadata?) {
            self.type = type
            self.image = image
        }
    }
}

extension Stripe.TerminalReaderReaderResourcePrintContent.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.TerminalReaderReaderResourcePrintContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}
