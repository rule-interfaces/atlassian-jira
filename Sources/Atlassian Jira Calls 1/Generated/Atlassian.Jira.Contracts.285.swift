import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Workflows {
    public struct Create: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflows {
    public var create: Atlassian.Jira.Path.Workflows.Create { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflows.Create {
    public func callAsFunction(
        scope: Atlassian.Jira.WorkflowScope? = nil,
        statuses: [Atlassian.Jira.WorkflowStatusUpdate]? = nil,
        workflows: [Atlassian.Jira.WorkflowCreate]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowCreateResponse {
        try await self.contract.workflows.create(AtlassianJiraContracts4.Workflows.Create.RequestValues.CallAsFunction(scope: scope, statuses: statuses, workflows: workflows))
    }
}
