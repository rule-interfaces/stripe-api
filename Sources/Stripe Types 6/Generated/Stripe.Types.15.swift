public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCatalogTrialOffer: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var duration: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferDuration
        public var endBehavior: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferEndBehavior
        public var id: String
        public var livemode: Bool
        public let object: Stripe.ProductCatalogTrialOffer.Object
        public var price: Stripe.ProductCatalogTrialOffer.Price
        public var nickname: String?

        public init(
            active: Bool,
            duration: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferDuration,
            endBehavior: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferEndBehavior,
            id: String,
            livemode: Bool,
            price: Stripe.ProductCatalogTrialOffer.Price,
            nickname: String? = nil
        ) {
            self.active = active
            self.duration = duration
            self.endBehavior = endBehavior
            self.id = id
            self.livemode = livemode
            self.price = price
            self.nickname = nickname
            self.object = .productCatalogTrialOffer
        }

        private init(
            active: Bool,
            duration: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferDuration,
            endBehavior: Stripe.ProductCatalogImplEndpointsTrialOfferResourceTrialOfferEndBehavior,
            id: String,
            livemode: Bool,
            object: Stripe.ProductCatalogTrialOffer.Object,
            price: Stripe.ProductCatalogTrialOffer.Price,
            nickname: String?
        ) {
            self.active = active
            self.duration = duration
            self.endBehavior = endBehavior
            self.id = id
            self.livemode = livemode
            self.object = object
            self.price = price
            self.nickname = nickname
        }
    }
}

extension Stripe.ProductCatalogTrialOffer.Object {
    public var description: String { rawValue }
}

extension Stripe.ProductCatalogTrialOffer.Price {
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

extension Stripe.ProductCatalogTrialOffer {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productCatalogTrialOffer = "product_catalog.trial_offer"
    }
}

extension Stripe.ProductCatalogTrialOffer {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case price(Stripe.Price)
        indirect case deletedPrice(Stripe.DeletedPrice)
        case other(JSON)
    }
}
