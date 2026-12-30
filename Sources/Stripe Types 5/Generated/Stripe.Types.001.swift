public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClimateProduct: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var currentPricesPerMetricTon: [String: Stripe.ClimateRemovalsProductsPrice]
        public var id: String
        public var livemode: Bool
        public var metricTonsAvailable: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var name: String
        public let object: Stripe.ClimateProduct.Object
        public var suppliers: [Stripe.ClimateSupplier]
        public var deliveryYear: Int64?

        public init(
            created: Int64,
            currentPricesPerMetricTon: [String: Stripe.ClimateRemovalsProductsPrice],
            id: String,
            livemode: Bool,
            metricTonsAvailable: Coder::Coder.Text<Decimal::Decimal.Format128>,
            name: String,
            suppliers: [Stripe.ClimateSupplier],
            deliveryYear: Int64? = nil
        ) {
            self.created = created
            self.currentPricesPerMetricTon = currentPricesPerMetricTon
            self.id = id
            self.livemode = livemode
            self.metricTonsAvailable = metricTonsAvailable
            self.name = name
            self.suppliers = suppliers
            self.deliveryYear = deliveryYear
            self.object = .climateProduct
        }

        private init(
            created: Int64,
            currentPricesPerMetricTon: [String: Stripe.ClimateRemovalsProductsPrice],
            id: String,
            livemode: Bool,
            metricTonsAvailable: Coder::Coder.Text<Decimal::Decimal.Format128>,
            name: String,
            object: Stripe.ClimateProduct.Object,
            suppliers: [Stripe.ClimateSupplier],
            deliveryYear: Int64?
        ) {
            self.created = created
            self.currentPricesPerMetricTon = currentPricesPerMetricTon
            self.id = id
            self.livemode = livemode
            self.metricTonsAvailable = metricTonsAvailable
            self.name = name
            self.object = object
            self.suppliers = suppliers
            self.deliveryYear = deliveryYear
        }
    }
}

extension Stripe.ClimateProduct.Object {
    public var description: String { rawValue }
}

extension Stripe.ClimateProduct {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case climateProduct = "climate.product"
    }
}
