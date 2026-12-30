public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Networks: Hashable, Sendable, JSON.Coded {
        public var available: [String]
        public var preferred: String?

        public init(available: [String], preferred: String? = nil) {
            self.available = available
            self.preferred = preferred
        }
    }
}
