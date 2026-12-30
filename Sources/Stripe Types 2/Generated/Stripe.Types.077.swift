public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceMandateNotificationAcssDebitData: Hashable, Sendable, JSON.Coded {
        public var statementDescriptor: String?

        public init(statementDescriptor: String? = nil) {
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceMandateNotificationBacsDebitData: Hashable, Sendable, JSON.Coded {
        public var last4: String?

        public init(last4: String? = nil) {
            self.last4 = last4
        }
    }
}
