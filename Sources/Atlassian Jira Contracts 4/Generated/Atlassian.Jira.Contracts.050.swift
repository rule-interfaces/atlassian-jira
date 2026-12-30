public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension AtlassianJiraContracts4.Version {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mergeto: Mergeto.Interface, Sendable {
        public protocol Interface {
            func merge(versionId: String, moveIssuesTo: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Version.Mergeto: HTTP.Interface {}

extension AtlassianJiraContracts4.Version.Mergeto.Merge: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/version"
        \.versionId
        "mergeto"
        \.moveIssuesTo
    }
}
