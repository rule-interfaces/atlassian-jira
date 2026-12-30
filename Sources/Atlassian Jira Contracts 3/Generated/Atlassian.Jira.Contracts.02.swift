public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts3.License.ApproximateLicenseCount {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductValue: ProductValue.Interface, Sendable {
        public protocol Interface {
            func get(applicationKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.LicenseMetric
        }
    }
}

extension AtlassianJiraContracts3.License.ApproximateLicenseCount.ProductValue: HTTP.Interface {}

extension AtlassianJiraContracts3.License.ApproximateLicenseCount.ProductValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/license/approximateLicenseCount/product"
        \.applicationKey
    }
}
