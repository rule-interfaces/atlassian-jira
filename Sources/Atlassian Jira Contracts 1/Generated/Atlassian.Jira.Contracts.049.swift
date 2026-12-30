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

extension AtlassianJiraContracts1.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fieldschemes: Fieldschemes.Interface, Sendable {
        public protocol Interface {
            var fields: AtlassianJiraContracts1.Config.Fieldschemes.Fields { get }
            var projects: AtlassianJiraContracts1.Config.Fieldschemes.Projects { get }
            func list(_ query: AtlassianJiraContracts1.Config.Fieldschemes.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetFieldAssociationSchemeResponsePage
            func create(_ request: AtlassianJiraContracts1.Config.Fieldschemes.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CreateFieldAssociationSchemeResponse
            func get(id: Int64) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetFieldAssociationSchemeByIdResponse
            func update(id: Int64, _ request: AtlassianJiraContracts1.Config.Fieldschemes.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UpdateFieldAssociationSchemeResponse
            func delete(id: Int64) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DeleteFieldAssociationSchemeResponse
            func clone(id: Int64, _ request: AtlassianJiraContracts1.Config.Fieldschemes.Request.Clone) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CreateFieldAssociationSchemeResponse
        }
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes: HTTP.Interface {}

extension AtlassianJiraContracts1.Config.Fieldschemes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/config/fieldschemes"
        HTTP.Query.form(AtlassianJiraContracts1.Config.Fieldschemes.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/config/fieldschemes"
        HTTP.Body.json(AtlassianJiraContracts1.Config.Fieldschemes.Request.Create.self)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/config/fieldschemes/projects")
        "rest/api/3/config/fieldschemes"
        \.id
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/config/fieldschemes/fields", "rest/api/3/config/fieldschemes/projects")
        "rest/api/3/config/fieldschemes"
        \.id
        HTTP.Body.json(AtlassianJiraContracts1.Config.Fieldschemes.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("rest/api/3/config/fieldschemes/fields")
        "rest/api/3/config/fieldschemes"
        \.id
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Clone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/config/fieldschemes"
        \.id
        "clone"
        HTTP.Body.json(AtlassianJiraContracts1.Config.Fieldschemes.Request.Clone.self)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes {
    public enum Request {}
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: [Int64]?
        public var query: String?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(projectId: [Int64]? = nil, query: String? = nil, startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.projectId = projectId
            self.query = query
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Request {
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

extension AtlassianJiraContracts1.Config.Fieldschemes.Request {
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

extension AtlassianJiraContracts1.Config.Fieldschemes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clone: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}
