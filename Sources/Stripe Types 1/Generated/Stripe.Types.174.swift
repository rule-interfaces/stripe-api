public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingNetworkTokenVisa: Hashable, Sendable, JSON.Coded {
        public var tokenReferenceId: String
        public var tokenRequestorId: String
        public var cardReferenceId: String?
        public var tokenRiskScore: String?

        public init(tokenReferenceId: String, tokenRequestorId: String, cardReferenceId: String? = nil, tokenRiskScore: String? = nil) {
            self.tokenReferenceId = tokenReferenceId
            self.tokenRequestorId = tokenRequestorId
            self.cardReferenceId = cardReferenceId
            self.tokenRiskScore = tokenRiskScore
        }
    }
}
