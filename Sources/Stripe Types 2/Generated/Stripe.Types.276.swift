public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConfigurationConfigurationResourceCurrencySpecificConfig: Hashable, Sendable, JSON.Coded {
        public var fixedAmounts: [Int64]?
        public var percentages: [Int64]?
        public var smartTipThreshold: Int64?

        public init(fixedAmounts: [Int64]? = nil, percentages: [Int64]? = nil, smartTipThreshold: Int64? = nil) {
            self.fixedAmounts = fixedAmounts
            self.percentages = percentages
            self.smartTipThreshold = smartTipThreshold
        }
    }
}
