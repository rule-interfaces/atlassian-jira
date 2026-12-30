public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: AtlassianJiraContracts2.Issue.Bulk.Request.CreateQuery,
                _ request: AtlassianJiraContracts2.Issue.Bulk.Request.Create
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CreatedIssues
        }
    }
}

extension AtlassianJiraContracts2.Issue.Bulk: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue/bulk"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Bulk.Request.CreateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Issue.Bulk.Request.Create.self)
    }
}

extension AtlassianJiraContracts2.Issue.Bulk {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Bulk.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("notifyUsers")
        public var notifyUsers: Bool?

        public init(notifyUsers: Bool? = nil) {
            self.notifyUsers = notifyUsers
        }
    }
}

extension AtlassianJiraContracts2.Issue.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("issueUpdates")
        public var issueUpdates: [Atlassian.Jira.IssueUpdateDetails]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(issueUpdates: [Atlassian.Jira.IssueUpdateDetails]? = nil, additional: [String: JSON] = [:]) {
            self.issueUpdates = issueUpdates
            self.additional = additional
        }
    }
}
