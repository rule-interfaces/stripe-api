public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementsActiveEntitlement: Hashable, Sendable, JSON.Coded {
        public var feature: Stripe.Expandable<Stripe.EntitlementsFeature>
        public var id: String
        public var livemode: Bool
        public var lookupKey: String
        public let object: Stripe.EntitlementsActiveEntitlement.Object

        public init(feature: Stripe.Expandable<Stripe.EntitlementsFeature>, id: String, livemode: Bool, lookupKey: String) {
            self.feature = feature
            self.id = id
            self.livemode = livemode
            self.lookupKey = lookupKey
            self.object = .entitlementsActiveEntitlement
        }

        private init(feature: Stripe.Expandable<Stripe.EntitlementsFeature>, id: String, livemode: Bool, lookupKey: String, object: Stripe.EntitlementsActiveEntitlement.Object) {
            self.feature = feature
            self.id = id
            self.livemode = livemode
            self.lookupKey = lookupKey
            self.object = object
        }
    }
}

extension Stripe.EntitlementsActiveEntitlement.Object {
    public var description: String { rawValue }
}

extension Stripe.EntitlementsActiveEntitlement {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entitlementsActiveEntitlement = "entitlements.active_entitlement"
    }
}
