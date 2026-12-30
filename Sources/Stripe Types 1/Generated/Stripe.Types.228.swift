public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedFinancialAccountFeatures: Hashable, Sendable, JSON.Coded {
        public var disableStripeUserAuthentication: Bool
        public var externalAccountCollection: Bool
        public var sendMoney: Bool
        public var transferBalance: Bool

        public init(disableStripeUserAuthentication: Bool, externalAccountCollection: Bool, sendMoney: Bool, transferBalance: Bool) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.externalAccountCollection = externalAccountCollection
            self.sendMoney = sendMoney
            self.transferBalance = transferBalance
        }
    }
}
