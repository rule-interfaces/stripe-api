public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConfigurationConfigurationResourceRebootWindow: Hashable, Sendable, JSON.Coded {
        public var endHour: Int64
        public var startHour: Int64

        public init(endHour: Int64, startHour: Int64) {
            self.endHour = endHour
            self.startHour = startHour
        }
    }
}
