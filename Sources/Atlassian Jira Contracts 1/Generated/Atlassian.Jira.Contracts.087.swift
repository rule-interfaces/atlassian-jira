public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Field {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Context: Context.Interface, Sendable {
        public protocol Interface {
            var defaultValue: AtlassianJiraContracts1.Field.Context.DefaultValue { get }
            var defaultValues: AtlassianJiraContracts1.Field.Context.DefaultValues { get }
            var issuetypemapping: AtlassianJiraContracts1.Field.Context.Issuetypemapping { get }
            var mapping: AtlassianJiraContracts1.Field.Context.Mapping { get }
            var projectmapping: AtlassianJiraContracts1.Field.Context.Projectmapping { get }
            var issuetype: AtlassianJiraContracts1.Field.Context.Issuetype { get }
            var option: AtlassianJiraContracts1.Field.Context.Option { get }
            var project: AtlassianJiraContracts1.Field.Context.Project { get }
            func list(fieldId: String, _ query: AtlassianJiraContracts1.Field.Context.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldContextPage
            func create(fieldId: String, _ request: AtlassianJiraContracts1.Field.Context.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CreateCustomFieldContext
            func update(fieldId: String, contextId: Int64, _ request: AtlassianJiraContracts1.Field.Context.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(fieldId: String, contextId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field.Context: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Context.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field"
        \.fieldId
        "context"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Context.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/field"
        \.fieldId
        "context"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.Request.Create.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/field/{}/context/defaultValue", "rest/api/3/field/{}/context/defaultValues")
        "rest/api/3/field"
        \.fieldId
        "context"
        \.contextId
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/field"
        \.fieldId
        "context"
        \.contextId
    }
}

extension AtlassianJiraContracts1.Field.Context {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Context.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("isAnyIssueType")
        public var isAnyIssueType: Bool?
        @Named("isGlobalContext")
        public var isGlobalContext: Bool?
        @Named("contextId")
        public var contextId: [Int64]?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(isAnyIssueType: Bool? = nil, isGlobalContext: Bool? = nil, contextId: [Int64]? = nil, startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.isAnyIssueType = isAnyIssueType
            self.isGlobalContext = isGlobalContext
            self.contextId = contextId
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var id: String?
        @Named("issueTypeIds")
        public var issueTypeIds: [String]?
        @Named("projectIds")
        public var projectIds: [String]?

        public init(name: String, description: String? = nil, id: String? = nil, issueTypeIds: [String]? = nil, projectIds: [String]? = nil) {
            self.name = name
            self.description = description
            self.id = id
            self.issueTypeIds = issueTypeIds
            self.projectIds = projectIds
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?

        public init(description: String? = nil, name: String? = nil) {
            self.description = description
            self.name = name
        }
    }
}
