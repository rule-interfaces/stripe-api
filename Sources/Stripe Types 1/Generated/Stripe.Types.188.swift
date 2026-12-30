public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateUsBankAccount: Hashable, Sendable, JSON.Coded {
        public var collectionMethod: String?

        public init(collectionMethod: String? = nil) {
            self.collectionMethod = collectionMethod
        }
    }
}
