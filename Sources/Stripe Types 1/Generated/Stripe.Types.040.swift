public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalEntityDob: Hashable, Sendable, JSON.Coded {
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

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Application: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Stripe.Application.Object
        public var name: String?

        public init(id: String, name: String? = nil) {
            self.id = id
            self.name = name
            self.object = .application
        }

        private init(id: String, object: Stripe.Application.Object, name: String?) {
            self.id = id
            self.object = object
            self.name = name
        }
    }
}

extension Stripe.Application.Object {
    public var description: String { rawValue }
}

extension Stripe.Application {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case application
    }
}
