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
    public struct DefaultValue: DefaultValue.Interface, Sendable {
        public protocol Interface {
            func list(
                fieldId: String,
                _ query: AtlassianJiraContracts1.Field.Context.DefaultValue.Request.ListQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldContextDefaultValuePage
            func set(fieldId: String, _ request: AtlassianJiraContracts1.Field.Context.DefaultValue.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.DefaultValue: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Context.DefaultValue.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field"
        \.fieldId
        "context/defaultValue"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Context.DefaultValue.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.DefaultValue.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/field"
        \.fieldId
        "context/defaultValue"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.DefaultValue.Request.Set.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.DefaultValue {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Context.DefaultValue.Request {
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

extension AtlassianJiraContracts1.Field.Context.DefaultValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("defaultValues")
        public var defaultValues: [Atlassian.Jira.CustomFieldContextDefaultValue]?

        public init(defaultValues: [Atlassian.Jira.CustomFieldContextDefaultValue]? = nil) {
            self.defaultValues = defaultValues
        }
    }
}
