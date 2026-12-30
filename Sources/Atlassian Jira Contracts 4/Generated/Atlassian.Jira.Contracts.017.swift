public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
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

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statuses: Statuses.Interface, Sendable {
        public protocol Interface {
            var byNames: AtlassianJiraContracts4.Statuses.ByNames { get }
            var search: AtlassianJiraContracts4.Statuses.Search { get }
            var project: AtlassianJiraContracts4.Statuses.Project { get }
            var projectUsages: AtlassianJiraContracts4.Statuses.ProjectUsages { get }
            var workflowUsages: AtlassianJiraContracts4.Statuses.WorkflowUsages { get }
            func list(_ query: AtlassianJiraContracts4.Statuses.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.JiraStatus]
            func create(_ request: AtlassianJiraContracts4.Statuses.Request.Create) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.JiraStatus]
            func update(_ request: AtlassianJiraContracts4.Statuses.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(_ query: AtlassianJiraContracts4.Statuses.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Statuses: HTTP.Interface {}

extension AtlassianJiraContracts4.Statuses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/statuses"
        HTTP.Query.form(AtlassianJiraContracts4.Statuses.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.Statuses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/statuses"
        HTTP.Body.json(AtlassianJiraContracts4.Statuses.Request.Create.self)
    }
}

extension AtlassianJiraContracts4.Statuses.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/statuses"
        HTTP.Body.json(AtlassianJiraContracts4.Statuses.Request.Update.self)
    }
}

extension AtlassianJiraContracts4.Statuses.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/statuses"
        HTTP.Query.form(AtlassianJiraContracts4.Statuses.Request.DeleteQuery.self).minimum(1, "id") { $0.id.count }
    }
}

extension AtlassianJiraContracts4.Statuses {
    public enum Request {}
}

extension AtlassianJiraContracts4.Statuses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]

        public init(id: [String]) {
            self.id = id
        }
    }
}

extension AtlassianJiraContracts4.Statuses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scope: Atlassian.Jira.StatusScope
        public var statuses: [Atlassian.Jira.StatusCreate]

        public init(scope: Atlassian.Jira.StatusScope, statuses: [Atlassian.Jira.StatusCreate]) {
            self.scope = scope
            self.statuses = statuses
        }
    }
}

extension AtlassianJiraContracts4.Statuses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var statuses: [Atlassian.Jira.StatusUpdate]

        public init(statuses: [Atlassian.Jira.StatusUpdate]) {
            self.statuses = statuses
        }
    }
}

extension AtlassianJiraContracts4.Statuses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]

        public init(id: [String]) {
            self.id = id
        }
    }
}
