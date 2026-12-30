public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageDimensions: Hashable, Sendable, JSON.Coded {
        public var height: Double
        public var length: Double
        public var weight: Double
        public var width: Double

        public init(height: Double, length: Double, weight: Double, width: Double) {
            self.height = height
            self.length = length
            self.weight = weight
            self.width = width
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationClientDeviceMetadata: Hashable, Sendable, JSON.Coded {
        public var radarSession: String

        public init(radarSession: String) {
            self.radarSession = radarSession
        }
    }
}
