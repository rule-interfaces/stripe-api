public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryOutboundPaymentsResourceOutboundPaymentResourceEndUserDetails: Hashable, Sendable, JSON.Coded {
        public var present: Bool
        public var ipAddress: String?

        public init(present: Bool, ipAddress: String? = nil) {
            self.present = present
            self.ipAddress = ipAddress
        }
    }
}
