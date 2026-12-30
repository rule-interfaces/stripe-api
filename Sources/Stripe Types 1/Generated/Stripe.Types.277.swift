public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingNetworkTokenAddress: Hashable, Sendable, JSON.Coded {
        public var line1: String
        public var postalCode: String

        public init(line1: String, postalCode: String) {
            self.line1 = line1
            self.postalCode = postalCode
        }
    }
}
