public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reporting: Reporting.Interface, Sendable {
        public protocol Interface {
            var reportRuns: StripeContracts7.Reporting.ReportRuns { get }
            var reportTypes: StripeContracts7.Reporting.ReportTypes { get }
        }
    }
}

extension StripeContracts7.Reporting: HTTP.Interface {}
