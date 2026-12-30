public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationPaymentDetails: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var description: String?
        public var moneyMovementDetails: Stripe.InsightsResourcesPaymentEvaluationMoneyMovementDetails?
        public var paymentMethodDetails: Stripe.InsightsResourcesPaymentEvaluationPaymentMethodDetails?
        public var shippingDetails: Stripe.InsightsResourcesPaymentEvaluationShipping?
        public var statementDescriptor: String?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            description: String? = nil,
            moneyMovementDetails: Stripe.InsightsResourcesPaymentEvaluationMoneyMovementDetails? = nil,
            paymentMethodDetails: Stripe.InsightsResourcesPaymentEvaluationPaymentMethodDetails? = nil,
            shippingDetails: Stripe.InsightsResourcesPaymentEvaluationShipping? = nil,
            statementDescriptor: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.description = description
            self.moneyMovementDetails = moneyMovementDetails
            self.paymentMethodDetails = paymentMethodDetails
            self.shippingDetails = shippingDetails
            self.statementDescriptor = statementDescriptor
        }
    }
}
