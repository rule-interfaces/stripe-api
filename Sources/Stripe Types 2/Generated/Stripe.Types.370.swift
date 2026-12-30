public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasurySharedResourceFailureDetailsAch: Hashable, Sendable, JSON.Coded {
        public var returnCode: String?
        public var returnReason: String?

        public init(returnCode: String? = nil, returnReason: String? = nil) {
            self.returnCode = returnCode
            self.returnReason = returnReason
        }
    }
}
