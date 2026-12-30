public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Task: Task.Interface, Sendable {
        public protocol Interface {
            func get(taskId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfAny
            func cancel(taskId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Task: HTTP.Interface {}

extension AtlassianJiraContracts4.Task.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/task"
        \.taskId
    }
}

extension AtlassianJiraContracts4.Task.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/task"
        \.taskId
        "cancel"
    }
}
