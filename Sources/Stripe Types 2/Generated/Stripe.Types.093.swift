public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeployPlanDeployPlanResourceRolloutStageInfo: Hashable, Sendable, JSON.Coded {
        public var connectedDeviceCount: Int64
        public var cumulativeServedDeviceCount: Int64
        public var rolloutPercent: Int64
        public var servedDeviceCount: Int64
        public var startedAt: Int64
        public var completedAt: Int64?

        public init(connectedDeviceCount: Int64, cumulativeServedDeviceCount: Int64, rolloutPercent: Int64, servedDeviceCount: Int64, startedAt: Int64, completedAt: Int64? = nil) {
            self.connectedDeviceCount = connectedDeviceCount
            self.cumulativeServedDeviceCount = cumulativeServedDeviceCount
            self.rolloutPercent = rolloutPercent
            self.servedDeviceCount = servedDeviceCount
            self.startedAt = startedAt
            self.completedAt = completedAt
        }
    }
}
