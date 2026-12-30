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

extension AtlassianJiraContracts2.Issuetypescheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mapping: Mapping.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts2.Issuetypescheme.Mapping.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeSchemeMappingPage
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Mapping: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetypescheme.Mapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuetypescheme/mapping"
        HTTP.Query.form(AtlassianJiraContracts2.Issuetypescheme.Mapping.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Mapping {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuetypescheme.Mapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("issueTypeSchemeId")
        public var issueTypeSchemeId: [Int64]?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, issueTypeSchemeId: [Int64]? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.issueTypeSchemeId = issueTypeSchemeId
        }
    }
}
