public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentData: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: [String: String]?

        public init(description: String? = nil, metadata: [String: String]? = nil) {
            self.description = description
            self.metadata = metadata
        }
    }
}
