public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPaymentsSettings: Hashable, Sendable, JSON.Coded {
        public var statementDescriptor: String?
        public var statementDescriptorKana: String?
        public var statementDescriptorKanji: String?

        public init(statementDescriptor: String? = nil, statementDescriptorKana: String? = nil, statementDescriptorKanji: String? = nil) {
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorKana = statementDescriptorKana
            self.statementDescriptorKanji = statementDescriptorKanji
        }
    }
}
