public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watching: Watching.Interface, Sendable {
        public protocol Interface {
            func check(_ request: AtlassianJiraContracts2.Issue.Watching.Request.Check) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkIssueIsWatching
        }
    }
}

extension AtlassianJiraContracts2.Issue.Watching: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Watching.Check: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue/watching"
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Watching.Request.Check.self)
    }
}

extension AtlassianJiraContracts2.Issue.Watching {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Watching.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Check: Hashable, Sendable, JSON.Coded {
        @Named("issueIds")
        public var issueIds: [String]

        public init(issueIds: [String]) {
            self.issueIds = issueIds
        }
    }
}
