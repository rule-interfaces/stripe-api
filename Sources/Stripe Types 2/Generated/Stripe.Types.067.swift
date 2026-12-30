public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutsTraceId: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var value: String?

        public init(status: String, value: String? = nil) {
            self.status = status
            self.value = value
        }
    }
}
