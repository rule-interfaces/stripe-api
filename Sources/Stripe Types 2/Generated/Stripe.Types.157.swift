public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundDestinationDetailsPaypal: Hashable, Sendable, JSON.Coded {
        public var networkDeclineCode: String?
        public var reference: String?
        public var referenceStatus: String?

        public init(networkDeclineCode: String? = nil, reference: String? = nil, referenceStatus: String? = nil) {
            self.networkDeclineCode = networkDeclineCode
            self.reference = reference
            self.referenceStatus = referenceStatus
        }
    }
}
