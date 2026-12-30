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

extension AtlassianJiraContracts1.Field {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contexts: Contexts.Interface, Sendable {
        public protocol Interface {
            func list(fieldId: String, _ query: AtlassianJiraContracts1.Field.Contexts.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContextPage
        }
    }
}

extension AtlassianJiraContracts1.Field.Contexts: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Contexts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field"
        \.fieldId
        "contexts"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Contexts.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Field.Contexts {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Contexts.Request {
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
