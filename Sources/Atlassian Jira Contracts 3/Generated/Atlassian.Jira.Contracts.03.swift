public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts3.License {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApproximateLicenseCount: ApproximateLicenseCount.Interface, Sendable {
        public protocol Interface {
            var productValue: AtlassianJiraContracts3.License.ApproximateLicenseCount.ProductValue { get }
            func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.LicenseMetric
        }
    }
}

extension AtlassianJiraContracts3.License.ApproximateLicenseCount: HTTP.Interface {}

extension AtlassianJiraContracts3.License.ApproximateLicenseCount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/license/approximateLicenseCount"
    }
}
