public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceThreeRiDetails: Hashable, Sendable, JSON.Coded {
        public var previousAuthentication: String
        public var type: Stripe.ThreeDSecureStandaloneResourceThreeRiDetails.TypeValue

        public init(previousAuthentication: String, type: Stripe.ThreeDSecureStandaloneResourceThreeRiDetails.TypeValue) {
            self.previousAuthentication = previousAuthentication
            self.type = type
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceThreeRiDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delayed_shipment": .delayedShipment
            case "other_payment": .otherPayment
            case "recurring": .recurring
            case "split_shipment": .splitShipment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delayedShipment: "delayed_shipment"
        case .otherPayment: "other_payment"
        case .recurring: "recurring"
        case .splitShipment: "split_shipment"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceThreeRiDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delayedShipment
        case otherPayment
        case recurring
        case splitShipment
        case other(String)
    }
}
