public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationPendingRequest: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var isAmountControllable: Bool
        public var merchantAmount: Int64
        public var merchantCurrency: Coder::Coder.Text<ISO.`4217`.Code>
        public var amountDetails: Stripe.IssuingAuthorizationAmountDetails?
        public var networkRiskScore: Int64?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            isAmountControllable: Bool,
            merchantAmount: Int64,
            merchantCurrency: Coder::Coder.Text<ISO.`4217`.Code>,
            amountDetails: Stripe.IssuingAuthorizationAmountDetails? = nil,
            networkRiskScore: Int64? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.isAmountControllable = isAmountControllable
            self.merchantAmount = merchantAmount
            self.merchantCurrency = merchantCurrency
            self.amountDetails = amountDetails
            self.networkRiskScore = networkRiskScore
        }
    }
}
