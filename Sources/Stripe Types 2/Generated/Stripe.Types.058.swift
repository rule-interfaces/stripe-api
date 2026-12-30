public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourcePauseCollection: Hashable, Sendable, JSON.Coded {
        public var behavior: Stripe.SubscriptionsResourcePauseCollection.Behavior
        public var resumesAt: Int64?

        public init(behavior: Stripe.SubscriptionsResourcePauseCollection.Behavior, resumesAt: Int64? = nil) {
            self.behavior = behavior
            self.resumesAt = resumesAt
        }
    }
}

extension Stripe.SubscriptionsResourcePauseCollection.Behavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "keep_as_draft": .keepAsDraft
            case "mark_uncollectible": .markUncollectible
            case "void": .void
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keepAsDraft: "keep_as_draft"
        case .markUncollectible: "mark_uncollectible"
        case .void: "void"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionsResourcePauseCollection {
    public enum Behavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keepAsDraft
        case markUncollectible
        case void
        case other(String)
    }
}
