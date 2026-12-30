public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoProvidedDetails: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var phone: String?

        public init(email: String? = nil, phone: String? = nil) {
            self.email = email
            self.phone = phone
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoRelatedPerson: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var person: String

        public init(account: String, person: String) {
            self.account = account
            self.person = person
        }
    }
}
