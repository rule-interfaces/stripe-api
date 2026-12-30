public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceCompletionBehaviorConfirmationPage: Hashable, Sendable, JSON.Coded {
        public var customMessage: String?

        public init(customMessage: String? = nil) {
            self.customMessage = customMessage
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceCompletionBehaviorRedirect: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}
