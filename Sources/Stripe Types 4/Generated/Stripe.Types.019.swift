public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2DeletedObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String?

        public init(id: String, object: String? = nil) {
            self.id = id
            self.object = object
        }
    }
}
