public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watchers: Watchers.Interface, Sendable {
        public protocol Interface {
            func get(issueIdOrKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Watchers
            func add(issueIdOrKey: String, _ request: String) async throws(Atlassian.Jira.Failure)
            func delete(issueIdOrKey: String, _ query: AtlassianJiraContracts2.Issue.Watchers.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issue.Watchers: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Watchers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue"
        \.issueIdOrKey
        "watchers"
    }
}

extension AtlassianJiraContracts2.Issue.Watchers.Add: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issue"
        \.issueIdOrKey
        "watchers"
        HTTP.Body.json(String.self)
    }
}

extension AtlassianJiraContracts2.Issue.Watchers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("rest/api/3/issue/properties/{}")
        "rest/api/3/issue"
        \.issueIdOrKey
        "watchers"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Watchers.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Watchers {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Watchers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var username: String?
        @Named("accountId")
        public var accountId: String?

        public init(username: String? = nil, accountId: String? = nil) {
            self.username = username
            self.accountId = accountId
        }
    }
}
