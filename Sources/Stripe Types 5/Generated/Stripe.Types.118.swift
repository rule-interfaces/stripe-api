public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryOutboundPaymentsResourceOutboundPaymentResourceTrackingDetails: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceTrackingDetails.TypeValue
        public var ach: Stripe.TreasuryOutboundPaymentsResourceAchTrackingDetails?
        public var usDomesticWire: Stripe.TreasuryOutboundPaymentsResourceUsDomesticWireTrackingDetails?

        public init(
            type: Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceTrackingDetails.TypeValue,
            ach: Stripe.TreasuryOutboundPaymentsResourceAchTrackingDetails? = nil,
            usDomesticWire: Stripe.TreasuryOutboundPaymentsResourceUsDomesticWireTrackingDetails? = nil
        ) {
            self.type = type
            self.ach = ach
            self.usDomesticWire = usDomesticWire
        }
    }
}

extension Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceTrackingDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "us_domestic_wire": .usDomesticWire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .usDomesticWire: "us_domestic_wire"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceTrackingDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case usDomesticWire
        case other(String)
    }
}
