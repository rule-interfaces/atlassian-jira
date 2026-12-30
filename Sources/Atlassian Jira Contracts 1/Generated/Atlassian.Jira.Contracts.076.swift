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

extension AtlassianJiraContracts1.Field.Context {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultValues: DefaultValues.Interface, Sendable {
        public protocol Interface {
            func list(fieldId: String, _ query: AtlassianJiraContracts1.Field.Context.DefaultValues.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContextDefaultValuesPage
            func set(fieldId: String, _ request: AtlassianJiraContracts1.Field.Context.DefaultValues.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.DefaultValues: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Context.DefaultValues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field"
        \.fieldId
        "context/defaultValues"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Context.DefaultValues.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.DefaultValues.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/field"
        \.fieldId
        "context/defaultValues"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.DefaultValues.Request.Set.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.DefaultValues {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Context.DefaultValues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("contextId")
        public var contextId: [Int64]?
        @Named("issueTypeId")
        public var issueTypeId: [String]?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(contextId: [Int64]? = nil, issueTypeId: [String]? = nil, startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.contextId = contextId
            self.issueTypeId = issueTypeId
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.DefaultValues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var contexts: [Atlassian.Jira.ContextDefaultValueUpdate]

        public init(contexts: [Atlassian.Jira.ContextDefaultValueUpdate]) {
            self.contexts = contexts
        }
    }
}
