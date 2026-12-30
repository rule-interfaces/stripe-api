public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identity: Identity.Interface, Sendable {
        public protocol Interface {
            var verificationReports: StripeContracts4.Identity.VerificationReports { get }
            var verificationSessions: StripeContracts4.Identity.VerificationSessions { get }
        }
    }
}

extension StripeContracts4.Identity: HTTP.Interface {}
