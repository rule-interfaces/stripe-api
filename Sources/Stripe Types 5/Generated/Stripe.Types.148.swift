public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationTokensResourcePaymentMethodOptionsResourceCard: Hashable, Sendable, JSON.Coded {
        public var cvcToken: String?
        public var installments: Stripe.ConfirmationTokensResourcePaymentMethodOptionsResourceCardResourceInstallment?

        public init(cvcToken: String? = nil, installments: Stripe.ConfirmationTokensResourcePaymentMethodOptionsResourceCardResourceInstallment? = nil) {
            self.cvcToken = cvcToken
            self.installments = installments
        }
    }
}
