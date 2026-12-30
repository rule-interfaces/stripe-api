public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceCodeVerificationFlow: Hashable, Sendable, JSON.Coded {
        public var attemptsRemaining: Int64
        public var status: String

        public init(attemptsRemaining: Int64, status: String) {
            self.attemptsRemaining = attemptsRemaining
            self.status = status
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeEps: Hashable, Sendable, JSON.Coded {
        public var reference: String?
        public var statementDescriptor: String?

        public init(reference: String? = nil, statementDescriptor: String? = nil) {
            self.reference = reference
            self.statementDescriptor = statementDescriptor
        }
    }
}
