public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionFleetCardholderPromptData: Hashable, Sendable, JSON.Coded {
        public var driverId: String?
        public var odometer: Int64?
        public var unspecifiedId: String?
        public var userId: String?
        public var vehicleNumber: String?

        public init(driverId: String? = nil, odometer: Int64? = nil, unspecifiedId: String? = nil, userId: String? = nil, vehicleNumber: String? = nil) {
            self.driverId = driverId
            self.odometer = odometer
            self.unspecifiedId = unspecifiedId
            self.userId = userId
            self.vehicleNumber = vehicleNumber
        }
    }
}
