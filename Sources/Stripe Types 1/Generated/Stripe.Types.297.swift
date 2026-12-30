public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPaypaySiteRestrictedSettings: Hashable, Sendable, JSON.Coded {
        public var paymentFlowFile: String?

        public init(paymentFlowFile: String? = nil) {
            self.paymentFlowFile = paymentFlowFile
        }
    }
}
