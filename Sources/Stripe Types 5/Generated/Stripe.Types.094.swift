public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionCodesResourceRestrictions: Hashable, Sendable, JSON.Coded {
        public var firstTimeTransaction: Bool
        public var currencyOptions: [String: Stripe.PromotionCodeCurrencyOption]?
        public var minimumAmount: Int64?
        public var minimumAmountCurrency: String?

        public init(firstTimeTransaction: Bool, currencyOptions: [String: Stripe.PromotionCodeCurrencyOption]? = nil, minimumAmount: Int64? = nil, minimumAmountCurrency: String? = nil) {
            self.firstTimeTransaction = firstTimeTransaction
            self.currencyOptions = currencyOptions
            self.minimumAmount = minimumAmount
            self.minimumAmountCurrency = minimumAmountCurrency
        }
    }
}
