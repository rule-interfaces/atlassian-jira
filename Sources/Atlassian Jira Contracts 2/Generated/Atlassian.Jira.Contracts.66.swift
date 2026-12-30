public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuesecurityschemes: Issuesecurityschemes.Interface, Sendable {
        public protocol Interface {
            var level: AtlassianJiraContracts2.Issuesecurityschemes.Level { get }
            var project: AtlassianJiraContracts2.Issuesecurityschemes.Project { get }
            var search: AtlassianJiraContracts2.Issuesecurityschemes.Search { get }
            var members: AtlassianJiraContracts2.Issuesecurityschemes.Members { get }
            func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecuritySchemes
            func create(_ request: AtlassianJiraContracts2.Issuesecurityschemes.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecuritySchemeId
            func get(schemeId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecurityScheme
            func update(schemeId: String, _ request: AtlassianJiraContracts2.Issuesecurityschemes.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(schemeId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuesecurityschemes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuesecurityschemes"
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issuesecurityschemes"
        HTTP.Body.json(AtlassianJiraContracts2.Issuesecurityschemes.Request.Create.self)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/issuesecurityschemes/level", "rest/api/3/issuesecurityschemes/project", "rest/api/3/issuesecurityschemes/search")
        "rest/api/3/issuesecurityschemes"
        \.schemeId
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("rest/api/3/issuesecurityschemes/project")
        "rest/api/3/issuesecurityschemes"
        \.schemeId
        HTTP.Body.json(AtlassianJiraContracts2.Issuesecurityschemes.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issuesecurityschemes"
        \.schemeId
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var levels: [Atlassian.Jira.SecuritySchemeLevel]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(name: String, description: String? = nil, levels: [Atlassian.Jira.SecuritySchemeLevel]? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.description = description
            self.levels = levels
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Request {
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
