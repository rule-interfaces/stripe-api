public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSent: Hashable, Sendable, JSON.Coded {
        public var emailSentAt: Int64
        public var emailSentTo: String

        public init(emailSentAt: Int64, emailSentTo: String) {
            self.emailSentAt = emailSentAt
            self.emailSentTo = emailSentTo
        }
    }
}
