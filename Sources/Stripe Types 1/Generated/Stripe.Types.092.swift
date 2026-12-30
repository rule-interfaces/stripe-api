public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalEntityDirectorshipDeclaration: Hashable, Sendable, JSON.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalEntityUboDeclaration: Hashable, Sendable, JSON.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}
