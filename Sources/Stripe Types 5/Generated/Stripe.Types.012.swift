public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductFeature: Hashable, Sendable, JSON.Coded {
        public var entitlementFeature: Stripe.EntitlementsFeature
        public var id: String
        public var livemode: Bool
        public let object: Stripe.ProductFeature.Object

        public init(entitlementFeature: Stripe.EntitlementsFeature, id: String, livemode: Bool) {
            self.entitlementFeature = entitlementFeature
            self.id = id
            self.livemode = livemode
            self.object = .productFeature
        }

        private init(entitlementFeature: Stripe.EntitlementsFeature, id: String, livemode: Bool, object: Stripe.ProductFeature.Object) {
            self.entitlementFeature = entitlementFeature
            self.id = id
            self.livemode = livemode
            self.object = object
        }
    }
}

extension Stripe.ProductFeature.Object {
    public var description: String { rawValue }
}

extension Stripe.ProductFeature {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productFeature = "product_feature"
    }
}
