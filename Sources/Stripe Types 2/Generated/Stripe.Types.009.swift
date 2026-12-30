public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenCardNetworks: Hashable, Sendable, JSON.Coded {
        public var preferred: String?

        public init(preferred: String? = nil) {
            self.preferred = preferred
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonRelationship: Hashable, Sendable, JSON.Coded {
        public var authorizer: Bool?
        public var director: Bool?
        public var executive: Bool?
        public var legalGuardian: Bool?
        public var owner: Bool?
        public var percentOwnership: Double?
        public var representative: Bool?
        public var title: String?

        public init(
            authorizer: Bool? = nil,
            director: Bool? = nil,
            executive: Bool? = nil,
            legalGuardian: Bool? = nil,
            owner: Bool? = nil,
            percentOwnership: Double? = nil,
            representative: Bool? = nil,
            title: String? = nil
        ) {
            self.authorizer = authorizer
            self.director = director
            self.executive = executive
            self.legalGuardian = legalGuardian
            self.owner = owner
            self.percentOwnership = percentOwnership
            self.representative = representative
            self.title = title
        }
    }
}
