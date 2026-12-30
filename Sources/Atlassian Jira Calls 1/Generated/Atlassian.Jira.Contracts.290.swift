import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Workflows {
    public struct Update: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflows {
    public var update: Atlassian.Jira.Path.Workflows.Update { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflows.Update {
    public func callAsFunction(
        statuses: [Atlassian.Jira.WorkflowStatusUpdate]? = nil,
        workflows: [Atlassian.Jira.WorkflowUpdate]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowUpdateResponse {
        try await self.contract.workflows.update(AtlassianJiraContracts4.Workflows.Update.RequestValues.CallAsFunction(statuses: statuses, workflows: workflows))
    }
}
