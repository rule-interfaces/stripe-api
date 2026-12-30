public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationFleetData: Hashable, Sendable, JSON.Coded {
        public var cardholderPromptData: Stripe.IssuingAuthorizationFleetCardholderPromptData?
        public var purchaseType: Stripe.IssuingAuthorizationFleetData.PurchaseType?
        public var reportedBreakdown: Stripe.IssuingAuthorizationFleetReportedBreakdown?
        public var serviceType: Stripe.IssuingAuthorizationFleetData.ServiceType?

        public init(
            cardholderPromptData: Stripe.IssuingAuthorizationFleetCardholderPromptData? = nil,
            purchaseType: Stripe.IssuingAuthorizationFleetData.PurchaseType? = nil,
            reportedBreakdown: Stripe.IssuingAuthorizationFleetReportedBreakdown? = nil,
            serviceType: Stripe.IssuingAuthorizationFleetData.ServiceType? = nil
        ) {
            self.cardholderPromptData = cardholderPromptData
            self.purchaseType = purchaseType
            self.reportedBreakdown = reportedBreakdown
            self.serviceType = serviceType
        }
    }
}

extension Stripe.IssuingAuthorizationFleetData.PurchaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fuel_and_non_fuel_purchase": .fuelAndNonFuelPurchase
            case "fuel_purchase": .fuelPurchase
            case "non_fuel_purchase": .nonFuelPurchase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fuelAndNonFuelPurchase: "fuel_and_non_fuel_purchase"
        case .fuelPurchase: "fuel_purchase"
        case .nonFuelPurchase: "non_fuel_purchase"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationFleetData.ServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full_service": .fullService
            case "non_fuel_transaction": .nonFuelTransaction
            case "self_service": .selfService
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullService: "full_service"
        case .nonFuelTransaction: "non_fuel_transaction"
        case .selfService: "self_service"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationFleetData {
    public enum PurchaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fuelAndNonFuelPurchase
        case fuelPurchase
        case nonFuelPurchase
        case other(String)
    }
}

extension Stripe.IssuingAuthorizationFleetData {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullService
        case nonFuelTransaction
        case selfService
        case other(String)
    }
}
