public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxLocation: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TaxLocation.Object
        public let type: Stripe.TaxLocation.TypeValue
        public var description: String?

        public init(address: Stripe.Address, id: String, livemode: Bool, description: String? = nil) {
            self.address = address
            self.id = id
            self.livemode = livemode
            self.description = description
            self.object = .taxLocation
            self.type = .performance
        }

        private init(address: Stripe.Address, id: String, livemode: Bool, object: Stripe.TaxLocation.Object, type: Stripe.TaxLocation.TypeValue, description: String?) {
            self.address = address
            self.id = id
            self.livemode = livemode
            self.object = object
            self.type = type
            self.description = description
        }
    }
}

extension Stripe.TaxLocation.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxLocation.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.TaxLocation {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxLocation = "tax.location"
    }
}

extension Stripe.TaxLocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case performance
    }
}
