public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSettings: Hashable, Sendable, JSON.Coded {
        public let object: Stripe.BalanceSettings.Object
        public var payments: Stripe.BalanceSettingsResourcePayments

        public init(payments: Stripe.BalanceSettingsResourcePayments) {
            self.payments = payments
            self.object = .balanceSettings
        }

        private init(object: Stripe.BalanceSettings.Object, payments: Stripe.BalanceSettingsResourcePayments) {
            self.object = object
            self.payments = payments
        }
    }
}

extension Stripe.BalanceSettings.Object {
    public var description: String { rawValue }
}

extension Stripe.BalanceSettings {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balanceSettings = "balance_settings"
    }
}
