public import Atlassian_Jira_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Votes: Votes.Interface, Sendable {
        public protocol Interface {
            func get(issueIdOrKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Votes
            func add(issueIdOrKey: String) async throws(Atlassian.Jira.Failure)
            func delete(issueIdOrKey: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issue.Votes: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Votes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue"
        \.issueIdOrKey
        "votes"
    }
}

extension AtlassianJiraContracts2.Issue.Votes.Add: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue"
        \.issueIdOrKey
        "votes"
    }
}

extension AtlassianJiraContracts2.Issue.Votes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("rest/api/3/issue/properties/{}")
        "rest/api/3/issue"
        \.issueIdOrKey
        "votes"
    }
}
