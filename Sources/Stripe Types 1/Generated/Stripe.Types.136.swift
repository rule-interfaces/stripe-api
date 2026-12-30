public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationTokenPaymentMethodPreviewLink: Hashable, Sendable, JSON.Coded {
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountrySpecVerificationFieldDetails: Hashable, Sendable, JSON.Coded {
        public var additional: [String]
        public var minimum: [String]

        public init(additional: [String], minimum: [String]) {
            self.additional = additional
            self.minimum = minimum
        }
    }
}
