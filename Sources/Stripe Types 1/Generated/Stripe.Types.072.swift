public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationNetworkData: Hashable, Sendable, JSON.Coded {
        public var acquiringInstitutionId: String?
        public var systemTraceAuditNumber: String?
        public var transactionId: String?

        public init(acquiringInstitutionId: String? = nil, systemTraceAuditNumber: String? = nil, transactionId: String? = nil) {
            self.acquiringInstitutionId = acquiringInstitutionId
            self.systemTraceAuditNumber = systemTraceAuditNumber
            self.transactionId = transactionId
        }
    }
}
