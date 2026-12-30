public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoSessionEmailOptions: Hashable, Sendable, JSON.Coded {
        public var requireVerification: Bool?

        public init(requireVerification: Bool? = nil) {
            self.requireVerification = requireVerification
        }
    }
}
