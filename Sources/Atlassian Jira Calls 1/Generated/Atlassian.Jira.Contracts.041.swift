import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Bulk {
    public struct QueueStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let taskId: String
    }
}

extension Atlassian.Jira.Path.Bulk {
    public func queue(_ taskId: String) -> Atlassian.Jira.Path.Bulk.QueueStep { .init(contract: contract, taskId: taskId) }
}

extension Atlassian.Jira.Path.Bulk.QueueStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkOperationProgress { try await self.contract.bulk.queue.get(taskId: self.taskId) }
}
