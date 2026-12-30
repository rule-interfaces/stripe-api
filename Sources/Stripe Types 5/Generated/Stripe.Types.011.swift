public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var created: Int64
        public var id: String
        public var images: [String]
        public var livemode: Bool
        public var marketingFeatures: [Stripe.ProductMarketingFeature]
        public var metadata: [String: String]
        public var name: String
        public let object: Stripe.Product.Object
        public var updated: Int64
        public var defaultPrice: Stripe.Expandable<Stripe.Price>?
        public var description: String?
        public var packageDimensions: Stripe.PackageDimensions?
        public var shippable: Bool?
        public var statementDescriptor: String?
        public var taxCode: Stripe.Expandable<Stripe.TaxCode>?
        public var taxDetails: Stripe.TaxProductTaxDetailsResourceTaxDetails?
        public var unitLabel: String?
        public var url: String?

        public init(
            active: Bool,
            created: Int64,
            id: String,
            images: [String],
            livemode: Bool,
            marketingFeatures: [Stripe.ProductMarketingFeature],
            metadata: [String: String],
            name: String,
            updated: Int64,
            defaultPrice: Stripe.Expandable<Stripe.Price>? = nil,
            description: String? = nil,
            packageDimensions: Stripe.PackageDimensions? = nil,
            shippable: Bool? = nil,
            statementDescriptor: String? = nil,
            taxCode: Stripe.Expandable<Stripe.TaxCode>? = nil,
            taxDetails: Stripe.TaxProductTaxDetailsResourceTaxDetails? = nil,
            unitLabel: String? = nil,
            url: String? = nil
        ) {
            self.active = active
            self.created = created
            self.id = id
            self.images = images
            self.livemode = livemode
            self.marketingFeatures = marketingFeatures
            self.metadata = metadata
            self.name = name
            self.updated = updated
            self.defaultPrice = defaultPrice
            self.description = description
            self.packageDimensions = packageDimensions
            self.shippable = shippable
            self.statementDescriptor = statementDescriptor
            self.taxCode = taxCode
            self.taxDetails = taxDetails
            self.unitLabel = unitLabel
            self.url = url
            self.object = .product
        }

        private init(
            active: Bool,
            created: Int64,
            id: String,
            images: [String],
            livemode: Bool,
            marketingFeatures: [Stripe.ProductMarketingFeature],
            metadata: [String: String],
            name: String,
            object: Stripe.Product.Object,
            updated: Int64,
            defaultPrice: Stripe.Expandable<Stripe.Price>?,
            description: String?,
            packageDimensions: Stripe.PackageDimensions?,
            shippable: Bool?,
            statementDescriptor: String?,
            taxCode: Stripe.Expandable<Stripe.TaxCode>?,
            taxDetails: Stripe.TaxProductTaxDetailsResourceTaxDetails?,
            unitLabel: String?,
            url: String?
        ) {
            self.active = active
            self.created = created
            self.id = id
            self.images = images
            self.livemode = livemode
            self.marketingFeatures = marketingFeatures
            self.metadata = metadata
            self.name = name
            self.object = object
            self.updated = updated
            self.defaultPrice = defaultPrice
            self.description = description
            self.packageDimensions = packageDimensions
            self.shippable = shippable
            self.statementDescriptor = statementDescriptor
            self.taxCode = taxCode
            self.taxDetails = taxDetails
            self.unitLabel = unitLabel
            self.url = url
        }
    }
}

extension Stripe.Product.Object {
    public var description: String { rawValue }
}

extension Stripe.Product {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case product
    }
}
