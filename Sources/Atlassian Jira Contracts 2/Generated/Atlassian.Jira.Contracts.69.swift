public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts2.Issuetype {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alternatives: Alternatives.Interface, Sendable {
        public protocol Interface {
            func list(issueTypeId: String) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.IssueTypeDetails]
        }
    }
}

extension AtlassianJiraContracts2.Issuetype.Alternatives: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetype.Alternatives.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuetype"
        \.issueTypeId
        "alternatives"
    }
}
