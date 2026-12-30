public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Field.Context.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(fieldId: String, contextId: Int64, _ request: AtlassianJiraContracts1.Field.Context.Project.Remove.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Project.Remove: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Context.Project.Remove.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/field"
        \.fieldId
        "context"
        \.contextId
        "project/remove"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.Project.Remove.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Project.Remove {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Field.Context.Project.Remove.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: [String]

        public init(projectIds: [String]) {
            self.projectIds = projectIds
        }
    }
}
