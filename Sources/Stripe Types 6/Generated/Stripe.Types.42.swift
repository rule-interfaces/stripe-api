public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionPurchaseDetails: Hashable, Sendable, JSON.Coded {
        public var fleet: Stripe.IssuingTransactionFleetData?
        public var flight: Stripe.IssuingTransactionFlightData?
        public var fuel: Stripe.IssuingTransactionFuelData?
        public var lodging: Stripe.IssuingTransactionLodgingData?
        public var receipt: [Stripe.IssuingTransactionReceiptData]?
        public var reference: String?

        public init(
            fleet: Stripe.IssuingTransactionFleetData? = nil,
            flight: Stripe.IssuingTransactionFlightData? = nil,
            fuel: Stripe.IssuingTransactionFuelData? = nil,
            lodging: Stripe.IssuingTransactionLodgingData? = nil,
            receipt: [Stripe.IssuingTransactionReceiptData]? = nil,
            reference: String? = nil
        ) {
            self.fleet = fleet
            self.flight = flight
            self.fuel = fuel
            self.lodging = lodging
            self.receipt = receipt
            self.reference = reference
        }
    }
}
