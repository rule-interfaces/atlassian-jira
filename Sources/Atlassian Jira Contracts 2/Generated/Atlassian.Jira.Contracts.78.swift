public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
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

extension AtlassianJiraContracts2.Issuetypescreenscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mapping: Mapping.Interface, Sendable {
        public protocol Interface {
            var `default`: AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Default { get }
            var remove: AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Remove { get }
            func list(_ query: AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeScreenSchemeItemPage
            func update(issueTypeScreenSchemeId: String, _ request: AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Request.Update) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Mapping: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuetypescreenscheme/mapping"
        HTTP.Query.form(AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuetypescreenscheme"
        \.issueTypeScreenSchemeId
        "mapping"
        HTTP.Body.json(AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Mapping {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("issueTypeScreenSchemeId")
        public var issueTypeScreenSchemeId: [Int64]?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, issueTypeScreenSchemeId: [Int64]? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.issueTypeScreenSchemeId = issueTypeScreenSchemeId
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeMappings")
        public var issueTypeMappings: [Atlassian.Jira.IssueTypeScreenSchemeMapping]

        public init(issueTypeMappings: [Atlassian.Jira.IssueTypeScreenSchemeMapping]) {
            self.issueTypeMappings = issueTypeMappings
        }
    }
}
