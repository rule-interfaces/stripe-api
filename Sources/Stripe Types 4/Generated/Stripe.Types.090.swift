public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountCardPaymentsSettings: Hashable, Sendable, JSON.Coded {
        public var declineOn: Stripe.AccountDeclineChargeOn?
        public var statementDescriptorPrefix: String?
        public var statementDescriptorPrefixKana: String?
        public var statementDescriptorPrefixKanji: String?

        public init(
            declineOn: Stripe.AccountDeclineChargeOn? = nil,
            statementDescriptorPrefix: String? = nil,
            statementDescriptorPrefixKana: String? = nil,
            statementDescriptorPrefixKanji: String? = nil
        ) {
            self.declineOn = declineOn
            self.statementDescriptorPrefix = statementDescriptorPrefix
            self.statementDescriptorPrefixKana = statementDescriptorPrefixKana
            self.statementDescriptorPrefixKanji = statementDescriptorPrefixKanji
        }
    }
}
