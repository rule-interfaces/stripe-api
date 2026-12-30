public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundTransfers: Hashable, Sendable, JSON.Coded {
        public var billingDetails: Stripe.TreasurySharedResourceBillingDetails
        public let type: Stripe.InboundTransfers.TypeValue
        public var usBankAccount: Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount?

        public init(billingDetails: Stripe.TreasurySharedResourceBillingDetails, usBankAccount: Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount? = nil) {
            self.billingDetails = billingDetails
            self.usBankAccount = usBankAccount
            self.type = .usBankAccount
        }

        private init(billingDetails: Stripe.TreasurySharedResourceBillingDetails, type: Stripe.InboundTransfers.TypeValue, usBankAccount: Stripe.InboundTransfersPaymentMethodDetailsUsBankAccount?) {
            self.billingDetails = billingDetails
            self.type = type
            self.usBankAccount = usBankAccount
        }
    }
}

extension Stripe.InboundTransfers.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.InboundTransfers {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usBankAccount = "us_bank_account"
    }
}
