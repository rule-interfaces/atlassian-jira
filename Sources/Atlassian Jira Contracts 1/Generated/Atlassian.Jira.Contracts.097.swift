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

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fieldconfiguration: Fieldconfiguration.Interface, Sendable {
        public protocol Interface {
            var fields: AtlassianJiraContracts1.Fieldconfiguration.Fields { get }
            func list(_ query: AtlassianJiraContracts1.Fieldconfiguration.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationDetailsPage
            func create(_ request: AtlassianJiraContracts1.Fieldconfiguration.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfiguration
            func update(id: Int64, _ request: AtlassianJiraContracts1.Fieldconfiguration.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(id: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Fieldconfiguration: HTTP.Interface {}

extension AtlassianJiraContracts1.Fieldconfiguration.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/fieldconfiguration"
        HTTP.Query.form(AtlassianJiraContracts1.Fieldconfiguration.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Fieldconfiguration.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/fieldconfiguration"
        HTTP.Body.json(AtlassianJiraContracts1.Fieldconfiguration.Request.Create.self)
    }
}

extension AtlassianJiraContracts1.Fieldconfiguration.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/fieldconfiguration"
        \.id
        HTTP.Body.json(AtlassianJiraContracts1.Fieldconfiguration.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Fieldconfiguration.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/fieldconfiguration"
        \.id
    }
}

extension AtlassianJiraContracts1.Fieldconfiguration {
    public enum Request {}
}

extension AtlassianJiraContracts1.Fieldconfiguration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var id: [Int64]?
        @Named("isDefault")
        public var isDefault: Bool?
        public var query: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, id: [Int64]? = nil, isDefault: Bool? = nil, query: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
            self.isDefault = isDefault
            self.query = query
        }
    }
}

extension AtlassianJiraContracts1.Fieldconfiguration.Request {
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

extension AtlassianJiraContracts1.Fieldconfiguration.Request {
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
