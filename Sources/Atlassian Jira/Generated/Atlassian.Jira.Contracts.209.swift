public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct WorkflowStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowId: String
    }
}

extension Atlassian.Jira.Path {
    public func workflow(_ workflowId: String) -> Atlassian.Jira.Path.WorkflowStep { .init(contract: contract, workflowId: workflowId) }
}

extension Atlassian.Jira.Path.WorkflowStep {
    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.workflow.delete(workflowId: self.workflowId) }
}
