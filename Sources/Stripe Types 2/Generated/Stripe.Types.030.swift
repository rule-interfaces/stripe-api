public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeCardPresent: Hashable, Sendable, JSON.Coded {
        public var applicationCryptogram: String?
        public var applicationPreferredName: String?
        public var authorizationCode: String?
        public var authorizationResponseCode: String?
        public var brand: String?
        public var country: String?
        public var cvmType: String?
        public var dataType: String?
        public var dedicatedFileName: String?
        public var emvAuthData: String?
        public var evidenceCustomerSignature: String?
        public var evidenceTransactionCertificate: String?
        public var expMonth: Int64?
        public var expYear: Int64?
        public var fingerprint: String?
        public var funding: String?
        public var last4: String?
        public var posDeviceId: String?
        public var posEntryMode: String?
        public var readMethod: String?
        public var reader: String?
        public var terminalVerificationResults: String?
        public var transactionStatusInformation: String?

        public init(
            applicationCryptogram: String? = nil,
            applicationPreferredName: String? = nil,
            authorizationCode: String? = nil,
            authorizationResponseCode: String? = nil,
            brand: String? = nil,
            country: String? = nil,
            cvmType: String? = nil,
            dataType: String? = nil,
            dedicatedFileName: String? = nil,
            emvAuthData: String? = nil,
            evidenceCustomerSignature: String? = nil,
            evidenceTransactionCertificate: String? = nil,
            expMonth: Int64? = nil,
            expYear: Int64? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            last4: String? = nil,
            posDeviceId: String? = nil,
            posEntryMode: String? = nil,
            readMethod: String? = nil,
            reader: String? = nil,
            terminalVerificationResults: String? = nil,
            transactionStatusInformation: String? = nil
        ) {
            self.applicationCryptogram = applicationCryptogram
            self.applicationPreferredName = applicationPreferredName
            self.authorizationCode = authorizationCode
            self.authorizationResponseCode = authorizationResponseCode
            self.brand = brand
            self.country = country
            self.cvmType = cvmType
            self.dataType = dataType
            self.dedicatedFileName = dedicatedFileName
            self.emvAuthData = emvAuthData
            self.evidenceCustomerSignature = evidenceCustomerSignature
            self.evidenceTransactionCertificate = evidenceTransactionCertificate
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.last4 = last4
            self.posDeviceId = posDeviceId
            self.posEntryMode = posEntryMode
            self.readMethod = readMethod
            self.reader = reader
            self.terminalVerificationResults = terminalVerificationResults
            self.transactionStatusInformation = transactionStatusInformation
        }
    }
}
