public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClimateOrder: Hashable, Sendable, JSON.Coded {
        public var amountFees: Int64
        public var amountSubtotal: Int64
        public var amountTotal: Int64
        public var created: Int64
        public var currency: String
        public var deliveryDetails: [Stripe.ClimateRemovalsOrderDeliveries]
        public var expectedDeliveryYear: Int64
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public var metricTons: Coder::Coder.Text<Decimal::Decimal.Format128>
        public let object: Stripe.ClimateOrder.Object
        public var product: Stripe.Expandable<Stripe.ClimateProduct>
        public var status: Stripe.ClimateOrder.Status
        public var beneficiary: Stripe.ClimateRemovalsBeneficiary?
        public var canceledAt: Int64?
        public var cancellationReason: Stripe.ClimateOrder.CancellationReason?
        public var certificate: String?
        public var confirmedAt: Int64?
        public var delayedAt: Int64?
        public var deliveredAt: Int64?
        public var productSubstitutedAt: Int64?

        public init(
            amountFees: Int64,
            amountSubtotal: Int64,
            amountTotal: Int64,
            created: Int64,
            currency: String,
            deliveryDetails: [Stripe.ClimateRemovalsOrderDeliveries],
            expectedDeliveryYear: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            metricTons: Coder::Coder.Text<Decimal::Decimal.Format128>,
            product: Stripe.Expandable<Stripe.ClimateProduct>,
            status: Stripe.ClimateOrder.Status,
            beneficiary: Stripe.ClimateRemovalsBeneficiary? = nil,
            canceledAt: Int64? = nil,
            cancellationReason: Stripe.ClimateOrder.CancellationReason? = nil,
            certificate: String? = nil,
            confirmedAt: Int64? = nil,
            delayedAt: Int64? = nil,
            deliveredAt: Int64? = nil,
            productSubstitutedAt: Int64? = nil
        ) {
            self.amountFees = amountFees
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
            self.created = created
            self.currency = currency
            self.deliveryDetails = deliveryDetails
            self.expectedDeliveryYear = expectedDeliveryYear
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.metricTons = metricTons
            self.product = product
            self.status = status
            self.beneficiary = beneficiary
            self.canceledAt = canceledAt
            self.cancellationReason = cancellationReason
            self.certificate = certificate
            self.confirmedAt = confirmedAt
            self.delayedAt = delayedAt
            self.deliveredAt = deliveredAt
            self.productSubstitutedAt = productSubstitutedAt
            self.object = .climateOrder
        }

        private init(
            amountFees: Int64,
            amountSubtotal: Int64,
            amountTotal: Int64,
            created: Int64,
            currency: String,
            deliveryDetails: [Stripe.ClimateRemovalsOrderDeliveries],
            expectedDeliveryYear: Int64,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            metricTons: Coder::Coder.Text<Decimal::Decimal.Format128>,
            object: Stripe.ClimateOrder.Object,
            product: Stripe.Expandable<Stripe.ClimateProduct>,
            status: Stripe.ClimateOrder.Status,
            beneficiary: Stripe.ClimateRemovalsBeneficiary?,
            canceledAt: Int64?,
            cancellationReason: Stripe.ClimateOrder.CancellationReason?,
            certificate: String?,
            confirmedAt: Int64?,
            delayedAt: Int64?,
            deliveredAt: Int64?,
            productSubstitutedAt: Int64?
        ) {
            self.amountFees = amountFees
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
            self.created = created
            self.currency = currency
            self.deliveryDetails = deliveryDetails
            self.expectedDeliveryYear = expectedDeliveryYear
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.metricTons = metricTons
            self.object = object
            self.product = product
            self.status = status
            self.beneficiary = beneficiary
            self.canceledAt = canceledAt
            self.cancellationReason = cancellationReason
            self.certificate = certificate
            self.confirmedAt = confirmedAt
            self.delayedAt = delayedAt
            self.deliveredAt = deliveredAt
            self.productSubstitutedAt = productSubstitutedAt
        }
    }
}

extension Stripe.ClimateOrder.CancellationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "expired": .expired
            case "product_unavailable": .productUnavailable
            case "requested": .requested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expired: "expired"
        case .productUnavailable: "product_unavailable"
        case .requested: "requested"
        case .other(let value): value
        }
    }
}

extension Stripe.ClimateOrder.Object {
    public var description: String { rawValue }
}

extension Stripe.ClimateOrder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaiting_funds": .awaitingFunds
            case "canceled": .canceled
            case "confirmed": .confirmed
            case "delivered": .delivered
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitingFunds: "awaiting_funds"
        case .canceled: "canceled"
        case .confirmed: "confirmed"
        case .delivered: "delivered"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension Stripe.ClimateOrder {
    public enum CancellationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expired
        case productUnavailable
        case requested
        case other(String)
    }
}

extension Stripe.ClimateOrder {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case climateOrder = "climate.order"
    }
}

extension Stripe.ClimateOrder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitingFunds
        case canceled
        case confirmed
        case delivered
        case open
        case other(String)
    }
}
