public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeAppealCard: Hashable, Sendable, JSON.Coded {
        public var reasonForFiling: String?
        public var supportingFiles: [String]?

        public init(reasonForFiling: String? = nil, supportingFiles: [String]? = nil) {
            self.reasonForFiling = reasonForFiling
            self.supportingFiles = supportingFiles
        }
    }
}
