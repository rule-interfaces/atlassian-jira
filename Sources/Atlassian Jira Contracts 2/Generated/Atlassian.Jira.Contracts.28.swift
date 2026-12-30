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

extension AtlassianJiraContracts2.Issue.Createmeta {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuetypes: Issuetypes.Interface, Sendable {
        public protocol Interface {
            func list(
                projectIdOrKey: String,
                _ query: AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.Request.ListProjectIdOrKeyQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfCreateMetaIssueTypes
            func list(
                projectIdOrKey: String,
                issueTypeId: String,
                _ query: AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.Request.ListProjectIdOrKeyIssueTypeIdQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PageOfCreateMetaIssueTypeWithField
        }
    }
}

extension AtlassianJiraContracts2.Issue.Createmeta.Issuetypes: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.ListProjectIdOrKeyQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue/createmeta"
        \.projectIdOrKey
        "issuetypes"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.Request.ListProjectIdOrKeyQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.ListProjectIdOrKeyIssueTypeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue/createmeta"
        \.projectIdOrKey
        "issuetypes"
        \.issueTypeId
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.Request.ListProjectIdOrKeyIssueTypeIdQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Createmeta.Issuetypes {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListProjectIdOrKeyQuery: Hashable, Sendable, Form.Coded {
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

extension AtlassianJiraContracts2.Issue.Createmeta.Issuetypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListProjectIdOrKeyIssueTypeIdQuery: Hashable, Sendable, Form.Coded {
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
