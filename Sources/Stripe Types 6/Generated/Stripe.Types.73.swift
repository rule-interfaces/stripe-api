public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCatalogImplEndpointsTrialOfferResourceTransition: Hashable, Sendable, JSON.Coded {
        public var price: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTransition.Price

        public init(price: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTransition.Price) {
            self.price = price
        }
    }
}

extension Stripe.ProductCatalogImplEndpointsTrialOfferResourceTransition.Price {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("price") { return .deletedPrice(try Stripe.DeletedPrice.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("price") { return .price(try Stripe.Price.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .price(let value): try Stripe.Price.coder.json(value)
                case .deletedPrice(let value): try Stripe.DeletedPrice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.ProductCatalogImplEndpointsTrialOfferResourceTransition {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case price(Stripe.Price)
        indirect case deletedPrice(Stripe.DeletedPrice)
        case other(JSON)
    }
}
