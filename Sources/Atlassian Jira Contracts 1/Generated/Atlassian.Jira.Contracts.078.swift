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

extension AtlassianJiraContracts1.Field.Context {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mapping: Mapping.Interface, Sendable {
        public protocol Interface {
            func list(
                fieldId: String,
                _ query: AtlassianJiraContracts1.Field.Context.Mapping.Request.ListQuery,
                _ request: AtlassianJiraContracts1.Field.Context.Mapping.Request.List
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContextForProjectAndIssueTypePage
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Mapping: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Context.Mapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/field"
        \.fieldId
        "context/mapping"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Context.Mapping.Request.ListQuery.self)
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.Mapping.Request.List.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Mapping {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Context.Mapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Mapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var mappings: [Atlassian.Jira.ProjectIssueTypeMapping]

        public init(mappings: [Atlassian.Jira.ProjectIssueTypeMapping]) {
            self.mappings = mappings
        }
    }
}
