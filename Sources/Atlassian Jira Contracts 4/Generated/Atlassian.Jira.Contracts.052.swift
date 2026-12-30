public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts4.Version {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UnresolvedIssueCount: UnresolvedIssueCount.Interface, Sendable {
        public protocol Interface {
            func get(versionId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.VersionUnresolvedIssuesCount
        }
    }
}

extension AtlassianJiraContracts4.Version.UnresolvedIssueCount: HTTP.Interface {}

extension AtlassianJiraContracts4.Version.UnresolvedIssueCount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/version"
        \.versionId
        "unresolvedIssueCount"
    }
}
