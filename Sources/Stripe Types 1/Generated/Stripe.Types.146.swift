public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForwardedRequestHeader: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoDataDocumentReportDateOfBirth: Hashable, Sendable, JSON.Coded {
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
