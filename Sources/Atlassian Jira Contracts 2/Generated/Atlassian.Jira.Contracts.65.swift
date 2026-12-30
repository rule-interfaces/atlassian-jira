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

extension AtlassianJiraContracts2.Issuesecurityschemes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                schemeId: String,
                _ query: AtlassianJiraContracts2.Issuesecurityschemes.Members.Request.ListQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueSecurityLevelMemberPage
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Members: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuesecurityschemes.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuesecurityschemes"
        \.schemeId
        "members"
        HTTP.Query.form(AtlassianJiraContracts2.Issuesecurityschemes.Members.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Members {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("issueSecurityLevelId")
        public var issueSecurityLevelId: [String]?
        public var expand: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, issueSecurityLevelId: [String]? = nil, expand: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.issueSecurityLevelId = issueSecurityLevelId
            self.expand = expand
        }
    }
}
