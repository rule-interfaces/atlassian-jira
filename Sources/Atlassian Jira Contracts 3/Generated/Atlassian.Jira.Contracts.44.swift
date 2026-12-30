public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Project.ClassificationLevel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get(projectIdOrKey: String) async throws(Atlassian.Jira.Failure) -> JSON
            func update(projectIdOrKey: String, _ request: AtlassianJiraContracts3.Project.ClassificationLevel.Default.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(projectIdOrKey: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Project.ClassificationLevel.Default: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.ClassificationLevel.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/project"
        \.projectIdOrKey
        "classification-level/default"
    }
}

extension AtlassianJiraContracts3.Project.ClassificationLevel.Default.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/project"
        \.projectIdOrKey
        "classification-level/default"
        HTTP.Body.json(AtlassianJiraContracts3.Project.ClassificationLevel.Default.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Project.ClassificationLevel.Default.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/project"
        \.projectIdOrKey
        "classification-level/default"
    }
}

extension AtlassianJiraContracts3.Project.ClassificationLevel.Default {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.ClassificationLevel.Default.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
