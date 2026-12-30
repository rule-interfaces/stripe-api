public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBacsDebitPaymentsSettings: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var serviceUserNumber: String?

        public init(displayName: String? = nil, serviceUserNumber: String? = nil) {
            self.displayName = displayName
            self.serviceUserNumber = serviceUserNumber
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountDashboardSettings: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var timezone: String?

        public init(displayName: String? = nil, timezone: String? = nil) {
            self.displayName = displayName
            self.timezone = timezone
        }
    }
}
