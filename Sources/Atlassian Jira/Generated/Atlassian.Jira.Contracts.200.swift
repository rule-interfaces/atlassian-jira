public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct TaskStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let taskId: String
    }
}

extension Atlassian.Jira.Path {
    public func task(_ taskId: String) -> Atlassian.Jira.Path.TaskStep { .init(contract: contract, taskId: taskId) }
}

extension Atlassian.Jira.Path.TaskStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfAny { try await self.contract.task.get(taskId: self.taskId) }

    public func cancel() async throws(Atlassian.Jira.Failure) { try await self.contract.task.cancel(taskId: self.taskId) }
}
