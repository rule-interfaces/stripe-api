public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountFeatures: Hashable, Sendable, JSON.Coded {
        public let object: Stripe.TreasuryFinancialAccountFeatures.Object
        public var cardIssuing: Stripe.TreasuryFinancialAccountsResourceToggleSettings?
        public var depositInsurance: Stripe.TreasuryFinancialAccountsResourceToggleSettings?
        public var financialAddresses: Stripe.TreasuryFinancialAccountsResourceFinancialAddressesFeatures?
        public var inboundTransfers: Stripe.TreasuryFinancialAccountsResourceInboundTransfers?
        public var intraStripeFlows: Stripe.TreasuryFinancialAccountsResourceToggleSettings?
        public var outboundPayments: Stripe.TreasuryFinancialAccountsResourceOutboundPayments?
        public var outboundTransfers: Stripe.TreasuryFinancialAccountsResourceOutboundTransfers?

        public init(
            cardIssuing: Stripe.TreasuryFinancialAccountsResourceToggleSettings? = nil,
            depositInsurance: Stripe.TreasuryFinancialAccountsResourceToggleSettings? = nil,
            financialAddresses: Stripe.TreasuryFinancialAccountsResourceFinancialAddressesFeatures? = nil,
            inboundTransfers: Stripe.TreasuryFinancialAccountsResourceInboundTransfers? = nil,
            intraStripeFlows: Stripe.TreasuryFinancialAccountsResourceToggleSettings? = nil,
            outboundPayments: Stripe.TreasuryFinancialAccountsResourceOutboundPayments? = nil,
            outboundTransfers: Stripe.TreasuryFinancialAccountsResourceOutboundTransfers? = nil
        ) {
            self.cardIssuing = cardIssuing
            self.depositInsurance = depositInsurance
            self.financialAddresses = financialAddresses
            self.inboundTransfers = inboundTransfers
            self.intraStripeFlows = intraStripeFlows
            self.outboundPayments = outboundPayments
            self.outboundTransfers = outboundTransfers
            self.object = .treasuryFinancialAccountFeatures
        }

        private init(
            object: Stripe.TreasuryFinancialAccountFeatures.Object,
            cardIssuing: Stripe.TreasuryFinancialAccountsResourceToggleSettings?,
            depositInsurance: Stripe.TreasuryFinancialAccountsResourceToggleSettings?,
            financialAddresses: Stripe.TreasuryFinancialAccountsResourceFinancialAddressesFeatures?,
            inboundTransfers: Stripe.TreasuryFinancialAccountsResourceInboundTransfers?,
            intraStripeFlows: Stripe.TreasuryFinancialAccountsResourceToggleSettings?,
            outboundPayments: Stripe.TreasuryFinancialAccountsResourceOutboundPayments?,
            outboundTransfers: Stripe.TreasuryFinancialAccountsResourceOutboundTransfers?
        ) {
            self.object = object
            self.cardIssuing = cardIssuing
            self.depositInsurance = depositInsurance
            self.financialAddresses = financialAddresses
            self.inboundTransfers = inboundTransfers
            self.intraStripeFlows = intraStripeFlows
            self.outboundPayments = outboundPayments
            self.outboundTransfers = outboundTransfers
        }
    }
}

extension Stripe.TreasuryFinancialAccountFeatures.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryFinancialAccountFeatures {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treasuryFinancialAccountFeatures = "treasury.financial_account_features"
    }
}
