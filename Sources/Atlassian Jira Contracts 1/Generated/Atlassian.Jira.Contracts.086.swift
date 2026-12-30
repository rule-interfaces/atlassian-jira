public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Field.Context {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            var remove: AtlassianJiraContracts1.Field.Context.Project.Remove { get }
            func set(fieldId: String, contextId: Int64, _ request: AtlassianJiraContracts1.Field.Context.Project.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Project: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Context.Project.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/field"
        \.fieldId
        "context"
        \.contextId
        "project"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.Project.Request.Set.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Project {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Context.Project.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: [String]

        public init(projectIds: [String]) {
            self.projectIds = projectIds
        }
    }
}
