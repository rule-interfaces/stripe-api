public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountDeclineChargeOn: Hashable, Sendable, JSON.Coded {
        public var avsFailure: Bool
        public var cvcFailure: Bool

        public init(avsFailure: Bool, cvcFailure: Bool) {
            self.avsFailure = avsFailure
            self.cvcFailure = cvcFailure
        }
    }
}
