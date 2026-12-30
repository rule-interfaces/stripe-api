public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KlarnaAddress: Hashable, Sendable, JSON.Coded {
        public var country: String?

        public init(country: String? = nil) {
            self.country = country
        }
    }
}
