public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queue: Queue.Interface, Sendable {
        public protocol Interface {
            func get(taskId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkOperationProgress
        }
    }
}

extension AtlassianJiraContracts1.Bulk.Queue: HTTP.Interface {}

extension AtlassianJiraContracts1.Bulk.Queue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/bulk/queue"
        \.taskId
    }
}
