public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalFlowsAfterCompletionHostedConfirmation: Hashable, Sendable, JSON.Coded {
        public var customMessage: String?

        public init(customMessage: String? = nil) {
            self.customMessage = customMessage
        }
    }
}
