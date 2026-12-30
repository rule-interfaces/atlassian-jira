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
import JSON

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Changelog: Changelog.Interface, Sendable {
        public protocol Interface {
            var list: AtlassianJiraContracts2.Issue.Changelog.List { get }
            func get(issueIdOrKey: String, _ query: AtlassianJiraContracts2.Issue.Changelog.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ChangelogPage
        }
    }
}

extension AtlassianJiraContracts2.Issue.Changelog: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Changelog.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue"
        \.issueIdOrKey
        "changelog"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Changelog.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Changelog {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Changelog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int32?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(startAt: Int32? = nil, maxResults: Int32? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}
