public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementsFeature: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var id: String
        public var livemode: Bool
        public var lookupKey: String
        public var metadata: [String: String]
        public var name: String
        public let object: Stripe.EntitlementsFeature.Object

        public init(active: Bool, id: String, livemode: Bool, lookupKey: String, metadata: [String: String], name: String) {
            self.active = active
            self.id = id
            self.livemode = livemode
            self.lookupKey = lookupKey
            self.metadata = metadata
            self.name = name
            self.object = .entitlementsFeature
        }

        private init(active: Bool, id: String, livemode: Bool, lookupKey: String, metadata: [String: String], name: String, object: Stripe.EntitlementsFeature.Object) {
            self.active = active
            self.id = id
            self.livemode = livemode
            self.lookupKey = lookupKey
            self.metadata = metadata
            self.name = name
            self.object = object
        }
    }
}

extension Stripe.EntitlementsFeature.Object {
    public var description: String { rawValue }
}

extension Stripe.EntitlementsFeature {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entitlementsFeature = "entitlements.feature"
    }
}
