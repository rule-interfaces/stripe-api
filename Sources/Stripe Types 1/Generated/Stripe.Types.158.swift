public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoSessionPhoneOptions: Hashable, Sendable, JSON.Coded {
        public var requireVerification: Bool?

        public init(requireVerification: Bool? = nil) {
            self.requireVerification = requireVerification
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoDataVerifiedOutputsDate: Hashable, Sendable, JSON.Coded {
        public var day: Int64?
        public var month: Int64?
        public var year: Int64?

        public init(day: Int64? = nil, month: Int64? = nil, year: Int64? = nil) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}
