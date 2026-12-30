public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts4.Version {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RelatedIssueCounts: RelatedIssueCounts.Interface, Sendable {
        public protocol Interface {
            func get(versionId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.VersionIssueCounts
        }
    }
}

extension AtlassianJiraContracts4.Version.RelatedIssueCounts: HTTP.Interface {}

extension AtlassianJiraContracts4.Version.RelatedIssueCounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/version"
        \.versionId
        "relatedIssueCounts"
    }
}
