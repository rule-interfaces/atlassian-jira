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

extension AtlassianJiraContracts1.App.Field.Context {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var list: AtlassianJiraContracts1.App.Field.Context.Configuration.List { get }
            func listFieldIdOrKey(
                fieldIdOrKey: String,
                _ query: AtlassianJiraContracts1.App.Field.Context.Configuration.Request.ListFieldIdOrKeyQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContextualConfigurationPage
            func update(fieldIdOrKey: String, _ request: AtlassianJiraContracts1.App.Field.Context.Configuration.Request.Update) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.App.Field.Context.Configuration: HTTP.Interface {}

extension AtlassianJiraContracts1.App.Field.Context.Configuration.ListFieldIdOrKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/app/field"
        \.fieldIdOrKey
        "context/configuration"
        HTTP.Query.form(AtlassianJiraContracts1.App.Field.Context.Configuration.Request.ListFieldIdOrKeyQuery.self)
    }
}

extension AtlassianJiraContracts1.App.Field.Context.Configuration.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/app/field"
        \.fieldIdOrKey
        "context/configuration"
        HTTP.Body.json(AtlassianJiraContracts1.App.Field.Context.Configuration.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.App.Field.Context.Configuration {
    public enum Request {}
}

extension AtlassianJiraContracts1.App.Field.Context.Configuration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListFieldIdOrKeyQuery: Hashable, Sendable, Form.Coded {
        public var id: [Int64]?
        @Named("fieldContextId")
        public var fieldContextId: [Int64]?
        @Named("issueId")
        public var issueId: Int64?
        @Named("projectKeyOrId")
        public var projectKeyOrId: String?
        @Named("issueTypeId")
        public var issueTypeId: String?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(
            id: [Int64]? = nil,
            fieldContextId: [Int64]? = nil,
            issueId: Int64? = nil,
            projectKeyOrId: String? = nil,
            issueTypeId: String? = nil,
            startAt: Int64? = nil,
            maxResults: Int32? = nil
        ) {
            self.id = id
            self.fieldContextId = fieldContextId
            self.issueId = issueId
            self.projectKeyOrId = projectKeyOrId
            self.issueTypeId = issueTypeId
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts1.App.Field.Context.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var configurations: [Atlassian.Jira.ContextualConfiguration]

        public init(configurations: [Atlassian.Jira.ContextualConfiguration]) {
            self.configurations = configurations
        }
    }
}
