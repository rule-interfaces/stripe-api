public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxCode: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var name: String
        public let object: Stripe.TaxCode.Object
        public var requirements: Stripe.TaxCodeRequirements?

        public init(description: String, id: String, name: String, requirements: Stripe.TaxCodeRequirements? = nil) {
            self.description = description
            self.id = id
            self.name = name
            self.requirements = requirements
            self.object = .taxCode
        }

        private init(description: String, id: String, name: String, object: Stripe.TaxCode.Object, requirements: Stripe.TaxCodeRequirements?) {
            self.description = description
            self.id = id
            self.name = name
            self.object = object
            self.requirements = requirements
        }
    }
}

extension Stripe.TaxCode.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxCode {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxCode = "tax_code"
    }
}
