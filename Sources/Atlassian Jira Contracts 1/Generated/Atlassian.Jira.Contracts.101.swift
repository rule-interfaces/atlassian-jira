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

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fieldconfigurationscheme: Fieldconfigurationscheme.Interface, Sendable {
        public protocol Interface {
            var mapping: AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping { get }
            var project: AtlassianJiraContracts1.Fieldconfigurationscheme.Project { get }
            func list(_ query: AtlassianJiraContracts1.Fieldconfigurationscheme.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationSchemePage
            func create(_ request: AtlassianJiraContracts1.Fieldconfigurationscheme.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationScheme
            func update(id: Int64, _ request: AtlassianJiraContracts1.Fieldconfigurationscheme.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(id: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme: HTTP.Interface {}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/fieldconfigurationscheme"
        HTTP.Query.form(AtlassianJiraContracts1.Fieldconfigurationscheme.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/fieldconfigurationscheme"
        HTTP.Body.json(AtlassianJiraContracts1.Fieldconfigurationscheme.Request.Create.self)
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/fieldconfigurationscheme/project")
        "rest/api/3/fieldconfigurationscheme"
        \.id
        HTTP.Body.json(AtlassianJiraContracts1.Fieldconfigurationscheme.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/fieldconfigurationscheme"
        \.id
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme {
    public enum Request {}
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var id: [Int64]?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, id: [Int64]? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
        }
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}
