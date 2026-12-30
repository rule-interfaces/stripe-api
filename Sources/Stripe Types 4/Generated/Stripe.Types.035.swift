public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementFinancialAddressCreditSimulation: Hashable, Sendable, JSON.Coded {
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementFinancialAddressCreditSimulation.Object
        public var status: String

        public init(livemode: Bool, status: String) {
            self.livemode = livemode
            self.status = status
            self.object = .v2MoneyManagementFinancialAddressCreditSimulation
        }

        private init(livemode: Bool, object: Stripe.V2MoneyManagementFinancialAddressCreditSimulation.Object, status: String) {
            self.livemode = livemode
            self.object = object
            self.status = status
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAddressCreditSimulation.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementFinancialAddressCreditSimulation {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementFinancialAddressCreditSimulation = "v2.money_management.financial_address_credit_simulation"
    }
}
