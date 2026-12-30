public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPayoutSettings: Hashable, Sendable, JSON.Coded {
        public var debitNegativeBalances: Bool
        public var schedule: Stripe.TransferSchedule
        public var statementDescriptor: String?

        public init(debitNegativeBalances: Bool, schedule: Stripe.TransferSchedule, statementDescriptor: String? = nil) {
            self.debitNegativeBalances = debitNegativeBalances
            self.schedule = schedule
            self.statementDescriptor = statementDescriptor
        }
    }
}
