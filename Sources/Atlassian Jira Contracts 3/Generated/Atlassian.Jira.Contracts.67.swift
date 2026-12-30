public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProjectCategory: ProjectCategory.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectCategory]
            func create(_ request: AtlassianJiraContracts3.ProjectCategory.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectCategory
            func get(id: Int64) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectCategory
            func update(id: Int64, _ request: AtlassianJiraContracts3.ProjectCategory.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UpdatedProjectCategory
            func delete(id: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.ProjectCategory: HTTP.Interface {}

extension AtlassianJiraContracts3.ProjectCategory.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/projectCategory"
    }
}

extension AtlassianJiraContracts3.ProjectCategory.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/projectCategory"
        HTTP.Body.json(AtlassianJiraContracts3.ProjectCategory.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.ProjectCategory.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/projectCategory"
        \.id
    }
}

extension AtlassianJiraContracts3.ProjectCategory.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/projectCategory"
        \.id
        HTTP.Body.json(AtlassianJiraContracts3.ProjectCategory.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.ProjectCategory.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/projectCategory"
        \.id
    }
}

extension AtlassianJiraContracts3.ProjectCategory {
    public enum Request {}
}

extension AtlassianJiraContracts3.ProjectCategory.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(description: String? = nil, id: String? = nil, name: String? = nil, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.description = description
            self.id = id
            self.name = name
            self.`self` = _self
        }
    }
}

extension AtlassianJiraContracts3.ProjectCategory.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(description: String? = nil, id: String? = nil, name: String? = nil, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.description = description
            self.id = id
            self.name = name
            self.`self` = _self
        }
    }
}
