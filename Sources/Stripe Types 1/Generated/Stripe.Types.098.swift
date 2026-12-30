public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountRequirementsError: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.AccountRequirementsError.Code
        public var reason: String
        public var requirement: String

        public init(code: Stripe.AccountRequirementsError.Code, reason: String, requirement: String) {
            self.code = code
            self.reason = reason
            self.requirement = requirement
        }
    }
}

extension Stripe.AccountRequirementsError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external_request": .externalRequest
            case "information_missing": .informationMissing
            case "invalid_address_city_state_postal_code": .invalidAddressCityStatePostalCode
            case "invalid_address_cmra_address": .invalidAddressCmraAddress
            case "invalid_address_highway_contract_box": .invalidAddressHighwayContractBox
            case "invalid_address_private_mailbox": .invalidAddressPrivateMailbox
            case "invalid_address_registered_agent_address": .invalidAddressRegisteredAgentAddress
            case "invalid_business_profile_name": .invalidBusinessProfileName
            case "invalid_business_profile_name_denylisted": .invalidBusinessProfileNameDenylisted
            case "invalid_company_name_denylisted": .invalidCompanyNameDenylisted
            case "invalid_dob_age_over_maximum": .invalidDobAgeOverMaximum
            case "invalid_dob_age_under_18": .invalidDobAgeUnder18
            case "invalid_dob_age_under_minimum": .invalidDobAgeUnderMinimum
            case "invalid_product_description_length": .invalidProductDescriptionLength
            case "invalid_product_description_url_match": .invalidProductDescriptionUrlMatch
            case "invalid_representative_country": .invalidRepresentativeCountry
            case "invalid_signator": .invalidSignator
            case "invalid_statement_descriptor_business_mismatch": .invalidStatementDescriptorBusinessMismatch
            case "invalid_statement_descriptor_denylisted": .invalidStatementDescriptorDenylisted
            case "invalid_statement_descriptor_length": .invalidStatementDescriptorLength
            case "invalid_statement_descriptor_prefix_denylisted": .invalidStatementDescriptorPrefixDenylisted
            case "invalid_statement_descriptor_prefix_mismatch": .invalidStatementDescriptorPrefixMismatch
            case "invalid_street_address": .invalidStreetAddress
            case "invalid_tax_id": .invalidTaxId
            case "invalid_tax_id_format": .invalidTaxIdFormat
            case "invalid_tos_acceptance": .invalidTosAcceptance
            case "invalid_url_denylisted": .invalidUrlDenylisted
            case "invalid_url_format": .invalidUrlFormat
            case "invalid_url_web_presence_detected": .invalidUrlWebPresenceDetected
            case "invalid_url_website_business_information_mismatch": .invalidUrlWebsiteBusinessInformationMismatch
            case "invalid_url_website_empty": .invalidUrlWebsiteEmpty
            case "invalid_url_website_inaccessible": .invalidUrlWebsiteInaccessible
            case "invalid_url_website_inaccessible_geoblocked": .invalidUrlWebsiteInaccessibleGeoblocked
            case "invalid_url_website_inaccessible_password_protected": .invalidUrlWebsiteInaccessiblePasswordProtected
            case "invalid_url_website_incomplete": .invalidUrlWebsiteIncomplete
            case "invalid_url_website_incomplete_cancellation_policy": .invalidUrlWebsiteIncompleteCancellationPolicy
            case "invalid_url_website_incomplete_customer_service_details": .invalidUrlWebsiteIncompleteCustomerServiceDetails
            case "invalid_url_website_incomplete_legal_restrictions": .invalidUrlWebsiteIncompleteLegalRestrictions
            case "invalid_url_website_incomplete_refund_policy": .invalidUrlWebsiteIncompleteRefundPolicy
            case "invalid_url_website_incomplete_return_policy": .invalidUrlWebsiteIncompleteReturnPolicy
            case "invalid_url_website_incomplete_terms_and_conditions": .invalidUrlWebsiteIncompleteTermsAndConditions
            case "invalid_url_website_incomplete_under_construction": .invalidUrlWebsiteIncompleteUnderConstruction
            case "invalid_url_website_other": .invalidUrlWebsiteOther
            case "invalid_value_other": .invalidValueOther
            case "unsupported_business_type": .unsupportedBusinessType
            case "verification_directors_mismatch": .verificationDirectorsMismatch
            case "verification_document_address_mismatch": .verificationDocumentAddressMismatch
            case "verification_document_address_missing": .verificationDocumentAddressMissing
            case "verification_document_corrupt": .verificationDocumentCorrupt
            case "verification_document_country_not_supported": .verificationDocumentCountryNotSupported
            case "verification_document_directors_mismatch": .verificationDocumentDirectorsMismatch
            case "verification_document_dob_mismatch": .verificationDocumentDobMismatch
            case "verification_document_duplicate_type": .verificationDocumentDuplicateType
            case "verification_document_expired": .verificationDocumentExpired
            case "verification_document_failed_copy": .verificationDocumentFailedCopy
            case "verification_document_failed_greyscale": .verificationDocumentFailedGreyscale
            case "verification_document_failed_other": .verificationDocumentFailedOther
            case "verification_document_failed_test_mode": .verificationDocumentFailedTestMode
            case "verification_document_fraudulent": .verificationDocumentFraudulent
            case "verification_document_id_number_mismatch": .verificationDocumentIdNumberMismatch
            case "verification_document_id_number_missing": .verificationDocumentIdNumberMissing
            case "verification_document_incomplete": .verificationDocumentIncomplete
            case "verification_document_invalid": .verificationDocumentInvalid
            case "verification_document_issue_or_expiry_date_missing": .verificationDocumentIssueOrExpiryDateMissing
            case "verification_document_manipulated": .verificationDocumentManipulated
            case "verification_document_missing_back": .verificationDocumentMissingBack
            case "verification_document_missing_front": .verificationDocumentMissingFront
            case "verification_document_name_mismatch": .verificationDocumentNameMismatch
            case "verification_document_name_missing": .verificationDocumentNameMissing
            case "verification_document_nationality_mismatch": .verificationDocumentNationalityMismatch
            case "verification_document_not_readable": .verificationDocumentNotReadable
            case "verification_document_not_signed": .verificationDocumentNotSigned
            case "verification_document_not_uploaded": .verificationDocumentNotUploaded
            case "verification_document_photo_mismatch": .verificationDocumentPhotoMismatch
            case "verification_document_too_large": .verificationDocumentTooLarge
            case "verification_document_type_not_supported": .verificationDocumentTypeNotSupported
            case "verification_extraneous_directors": .verificationExtraneousDirectors
            case "verification_failed_address_match": .verificationFailedAddressMatch
            case "verification_failed_authorizer_authority": .verificationFailedAuthorizerAuthority
            case "verification_failed_business_iec_number": .verificationFailedBusinessIecNumber
            case "verification_failed_document_match": .verificationFailedDocumentMatch
            case "verification_failed_id_number_match": .verificationFailedIdNumberMatch
            case "verification_failed_keyed_identity": .verificationFailedKeyedIdentity
            case "verification_failed_keyed_match": .verificationFailedKeyedMatch
            case "verification_failed_name_match": .verificationFailedNameMatch
            case "verification_failed_other": .verificationFailedOther
            case "verification_failed_representative_authority": .verificationFailedRepresentativeAuthority
            case "verification_failed_residential_address": .verificationFailedResidentialAddress
            case "verification_failed_tax_id_match": .verificationFailedTaxIdMatch
            case "verification_failed_tax_id_not_issued": .verificationFailedTaxIdNotIssued
            case "verification_legal_entity_structure_mismatch": .verificationLegalEntityStructureMismatch
            case "verification_missing_directors": .verificationMissingDirectors
            case "verification_missing_executives": .verificationMissingExecutives
            case "verification_missing_owners": .verificationMissingOwners
            case "verification_rejected_ownership_exemption_reason": .verificationRejectedOwnershipExemptionReason
            case "verification_requires_additional_memorandum_of_associations": .verificationRequiresAdditionalMemorandumOfAssociations
            case "verification_requires_additional_proof_of_registration": .verificationRequiresAdditionalProofOfRegistration
            case "verification_supportability": .verificationSupportability
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .externalRequest: "external_request"
        case .informationMissing: "information_missing"
        case .invalidAddressCityStatePostalCode: "invalid_address_city_state_postal_code"
        case .invalidAddressCmraAddress: "invalid_address_cmra_address"
        case .invalidAddressHighwayContractBox: "invalid_address_highway_contract_box"
        case .invalidAddressPrivateMailbox: "invalid_address_private_mailbox"
        case .invalidAddressRegisteredAgentAddress: "invalid_address_registered_agent_address"
        case .invalidBusinessProfileName: "invalid_business_profile_name"
        case .invalidBusinessProfileNameDenylisted: "invalid_business_profile_name_denylisted"
        case .invalidCompanyNameDenylisted: "invalid_company_name_denylisted"
        case .invalidDobAgeOverMaximum: "invalid_dob_age_over_maximum"
        case .invalidDobAgeUnder18: "invalid_dob_age_under_18"
        case .invalidDobAgeUnderMinimum: "invalid_dob_age_under_minimum"
        case .invalidProductDescriptionLength: "invalid_product_description_length"
        case .invalidProductDescriptionUrlMatch: "invalid_product_description_url_match"
        case .invalidRepresentativeCountry: "invalid_representative_country"
        case .invalidSignator: "invalid_signator"
        case .invalidStatementDescriptorBusinessMismatch: "invalid_statement_descriptor_business_mismatch"
        case .invalidStatementDescriptorDenylisted: "invalid_statement_descriptor_denylisted"
        case .invalidStatementDescriptorLength: "invalid_statement_descriptor_length"
        case .invalidStatementDescriptorPrefixDenylisted: "invalid_statement_descriptor_prefix_denylisted"
        case .invalidStatementDescriptorPrefixMismatch: "invalid_statement_descriptor_prefix_mismatch"
        case .invalidStreetAddress: "invalid_street_address"
        case .invalidTaxId: "invalid_tax_id"
        case .invalidTaxIdFormat: "invalid_tax_id_format"
        case .invalidTosAcceptance: "invalid_tos_acceptance"
        case .invalidUrlDenylisted: "invalid_url_denylisted"
        case .invalidUrlFormat: "invalid_url_format"
        case .invalidUrlWebPresenceDetected: "invalid_url_web_presence_detected"
        case .invalidUrlWebsiteBusinessInformationMismatch: "invalid_url_website_business_information_mismatch"
        case .invalidUrlWebsiteEmpty: "invalid_url_website_empty"
        case .invalidUrlWebsiteInaccessible: "invalid_url_website_inaccessible"
        case .invalidUrlWebsiteInaccessibleGeoblocked: "invalid_url_website_inaccessible_geoblocked"
        case .invalidUrlWebsiteInaccessiblePasswordProtected: "invalid_url_website_inaccessible_password_protected"
        case .invalidUrlWebsiteIncomplete: "invalid_url_website_incomplete"
        case .invalidUrlWebsiteIncompleteCancellationPolicy: "invalid_url_website_incomplete_cancellation_policy"
        case .invalidUrlWebsiteIncompleteCustomerServiceDetails: "invalid_url_website_incomplete_customer_service_details"
        case .invalidUrlWebsiteIncompleteLegalRestrictions: "invalid_url_website_incomplete_legal_restrictions"
        case .invalidUrlWebsiteIncompleteRefundPolicy: "invalid_url_website_incomplete_refund_policy"
        case .invalidUrlWebsiteIncompleteReturnPolicy: "invalid_url_website_incomplete_return_policy"
        case .invalidUrlWebsiteIncompleteTermsAndConditions: "invalid_url_website_incomplete_terms_and_conditions"
        case .invalidUrlWebsiteIncompleteUnderConstruction: "invalid_url_website_incomplete_under_construction"
        case .invalidUrlWebsiteOther: "invalid_url_website_other"
        case .invalidValueOther: "invalid_value_other"
        case .unsupportedBusinessType: "unsupported_business_type"
        case .verificationDirectorsMismatch: "verification_directors_mismatch"
        case .verificationDocumentAddressMismatch: "verification_document_address_mismatch"
        case .verificationDocumentAddressMissing: "verification_document_address_missing"
        case .verificationDocumentCorrupt: "verification_document_corrupt"
        case .verificationDocumentCountryNotSupported: "verification_document_country_not_supported"
        case .verificationDocumentDirectorsMismatch: "verification_document_directors_mismatch"
        case .verificationDocumentDobMismatch: "verification_document_dob_mismatch"
        case .verificationDocumentDuplicateType: "verification_document_duplicate_type"
        case .verificationDocumentExpired: "verification_document_expired"
        case .verificationDocumentFailedCopy: "verification_document_failed_copy"
        case .verificationDocumentFailedGreyscale: "verification_document_failed_greyscale"
        case .verificationDocumentFailedOther: "verification_document_failed_other"
        case .verificationDocumentFailedTestMode: "verification_document_failed_test_mode"
        case .verificationDocumentFraudulent: "verification_document_fraudulent"
        case .verificationDocumentIdNumberMismatch: "verification_document_id_number_mismatch"
        case .verificationDocumentIdNumberMissing: "verification_document_id_number_missing"
        case .verificationDocumentIncomplete: "verification_document_incomplete"
        case .verificationDocumentInvalid: "verification_document_invalid"
        case .verificationDocumentIssueOrExpiryDateMissing: "verification_document_issue_or_expiry_date_missing"
        case .verificationDocumentManipulated: "verification_document_manipulated"
        case .verificationDocumentMissingBack: "verification_document_missing_back"
        case .verificationDocumentMissingFront: "verification_document_missing_front"
        case .verificationDocumentNameMismatch: "verification_document_name_mismatch"
        case .verificationDocumentNameMissing: "verification_document_name_missing"
        case .verificationDocumentNationalityMismatch: "verification_document_nationality_mismatch"
        case .verificationDocumentNotReadable: "verification_document_not_readable"
        case .verificationDocumentNotSigned: "verification_document_not_signed"
        case .verificationDocumentNotUploaded: "verification_document_not_uploaded"
        case .verificationDocumentPhotoMismatch: "verification_document_photo_mismatch"
        case .verificationDocumentTooLarge: "verification_document_too_large"
        case .verificationDocumentTypeNotSupported: "verification_document_type_not_supported"
        case .verificationExtraneousDirectors: "verification_extraneous_directors"
        case .verificationFailedAddressMatch: "verification_failed_address_match"
        case .verificationFailedAuthorizerAuthority: "verification_failed_authorizer_authority"
        case .verificationFailedBusinessIecNumber: "verification_failed_business_iec_number"
        case .verificationFailedDocumentMatch: "verification_failed_document_match"
        case .verificationFailedIdNumberMatch: "verification_failed_id_number_match"
        case .verificationFailedKeyedIdentity: "verification_failed_keyed_identity"
        case .verificationFailedKeyedMatch: "verification_failed_keyed_match"
        case .verificationFailedNameMatch: "verification_failed_name_match"
        case .verificationFailedOther: "verification_failed_other"
        case .verificationFailedRepresentativeAuthority: "verification_failed_representative_authority"
        case .verificationFailedResidentialAddress: "verification_failed_residential_address"
        case .verificationFailedTaxIdMatch: "verification_failed_tax_id_match"
        case .verificationFailedTaxIdNotIssued: "verification_failed_tax_id_not_issued"
        case .verificationLegalEntityStructureMismatch: "verification_legal_entity_structure_mismatch"
        case .verificationMissingDirectors: "verification_missing_directors"
        case .verificationMissingExecutives: "verification_missing_executives"
        case .verificationMissingOwners: "verification_missing_owners"
        case .verificationRejectedOwnershipExemptionReason: "verification_rejected_ownership_exemption_reason"
        case .verificationRequiresAdditionalMemorandumOfAssociations: "verification_requires_additional_memorandum_of_associations"
        case .verificationRequiresAdditionalProofOfRegistration: "verification_requires_additional_proof_of_registration"
        case .verificationSupportability: "verification_supportability"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountRequirementsError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case externalRequest
        case informationMissing
        case invalidAddressCityStatePostalCode
        case invalidAddressCmraAddress
        case invalidAddressHighwayContractBox
        case invalidAddressPrivateMailbox
        case invalidAddressRegisteredAgentAddress
        case invalidBusinessProfileName
        case invalidBusinessProfileNameDenylisted
        case invalidCompanyNameDenylisted
        case invalidDobAgeOverMaximum
        case invalidDobAgeUnder18
        case invalidDobAgeUnderMinimum
        case invalidProductDescriptionLength
        case invalidProductDescriptionUrlMatch
        case invalidRepresentativeCountry
        case invalidSignator
        case invalidStatementDescriptorBusinessMismatch
        case invalidStatementDescriptorDenylisted
        case invalidStatementDescriptorLength
        case invalidStatementDescriptorPrefixDenylisted
        case invalidStatementDescriptorPrefixMismatch
        case invalidStreetAddress
        case invalidTaxId
        case invalidTaxIdFormat
        case invalidTosAcceptance
        case invalidUrlDenylisted
        case invalidUrlFormat
        case invalidUrlWebPresenceDetected
        case invalidUrlWebsiteBusinessInformationMismatch
        case invalidUrlWebsiteEmpty
        case invalidUrlWebsiteInaccessible
        case invalidUrlWebsiteInaccessibleGeoblocked
        case invalidUrlWebsiteInaccessiblePasswordProtected
        case invalidUrlWebsiteIncomplete
        case invalidUrlWebsiteIncompleteCancellationPolicy
        case invalidUrlWebsiteIncompleteCustomerServiceDetails
        case invalidUrlWebsiteIncompleteLegalRestrictions
        case invalidUrlWebsiteIncompleteRefundPolicy
        case invalidUrlWebsiteIncompleteReturnPolicy
        case invalidUrlWebsiteIncompleteTermsAndConditions
        case invalidUrlWebsiteIncompleteUnderConstruction
        case invalidUrlWebsiteOther
        case invalidValueOther
        case unsupportedBusinessType
        case verificationDirectorsMismatch
        case verificationDocumentAddressMismatch
        case verificationDocumentAddressMissing
        case verificationDocumentCorrupt
        case verificationDocumentCountryNotSupported
        case verificationDocumentDirectorsMismatch
        case verificationDocumentDobMismatch
        case verificationDocumentDuplicateType
        case verificationDocumentExpired
        case verificationDocumentFailedCopy
        case verificationDocumentFailedGreyscale
        case verificationDocumentFailedOther
        case verificationDocumentFailedTestMode
        case verificationDocumentFraudulent
        case verificationDocumentIdNumberMismatch
        case verificationDocumentIdNumberMissing
        case verificationDocumentIncomplete
        case verificationDocumentInvalid
        case verificationDocumentIssueOrExpiryDateMissing
        case verificationDocumentManipulated
        case verificationDocumentMissingBack
        case verificationDocumentMissingFront
        case verificationDocumentNameMismatch
        case verificationDocumentNameMissing
        case verificationDocumentNationalityMismatch
        case verificationDocumentNotReadable
        case verificationDocumentNotSigned
        case verificationDocumentNotUploaded
        case verificationDocumentPhotoMismatch
        case verificationDocumentTooLarge
        case verificationDocumentTypeNotSupported
        case verificationExtraneousDirectors
        case verificationFailedAddressMatch
        case verificationFailedAuthorizerAuthority
        case verificationFailedBusinessIecNumber
        case verificationFailedDocumentMatch
        case verificationFailedIdNumberMatch
        case verificationFailedKeyedIdentity
        case verificationFailedKeyedMatch
        case verificationFailedNameMatch
        case verificationFailedOther
        case verificationFailedRepresentativeAuthority
        case verificationFailedResidentialAddress
        case verificationFailedTaxIdMatch
        case verificationFailedTaxIdNotIssued
        case verificationLegalEntityStructureMismatch
        case verificationMissingDirectors
        case verificationMissingExecutives
        case verificationMissingOwners
        case verificationRejectedOwnershipExemptionReason
        case verificationRequiresAdditionalMemorandumOfAssociations
        case verificationRequiresAdditionalProofOfRegistration
        case verificationSupportability
        case other(String)
    }
}
