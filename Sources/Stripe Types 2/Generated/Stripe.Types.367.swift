public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceFileMetadata: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var filename: String
        public var size: Int64
        public var type: String

        public init(createdAt: Int64, filename: String, size: Int64, type: String) {
            self.createdAt = createdAt
            self.filename = filename
            self.size = size
            self.type = type
        }
    }
}
