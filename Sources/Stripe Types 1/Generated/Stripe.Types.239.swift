public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSettingsResourceStartOfDay: Hashable, Sendable, JSON.Coded {
        public var hour: Int64
        public var minutes: Int64
        public var timezone: String

        public init(hour: Int64, minutes: Int64, timezone: String) {
            self.hour = hour
            self.minutes = minutes
            self.timezone = timezone
        }
    }
}
