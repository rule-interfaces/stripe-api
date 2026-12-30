public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPaypaySiteInDevelopmentSettings: Hashable, Sendable, JSON.Coded {
        public var passwordProvided: Bool?
        public var username: String?

        public init(passwordProvided: Bool? = nil, username: String? = nil) {
            self.passwordProvided = passwordProvided
            self.username = username
        }
    }
}
