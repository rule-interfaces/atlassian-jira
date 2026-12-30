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
import JSON

extension AtlassianJiraContracts1.Field.Context {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projectmapping: Projectmapping.Interface, Sendable {
        public protocol Interface {
            func list(
                fieldId: String,
                _ query: AtlassianJiraContracts1.Field.Context.Projectmapping.Request.ListQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldContextProjectMappingPage
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Projectmapping: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Context.Projectmapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field"
        \.fieldId
        "context/projectmapping"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Context.Projectmapping.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Projectmapping {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Context.Projectmapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("contextId")
        public var contextId: [Int64]?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(contextId: [Int64]? = nil, startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.contextId = contextId
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}
