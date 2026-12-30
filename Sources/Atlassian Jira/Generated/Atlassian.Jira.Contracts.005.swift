public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Workflowscheme.Update {
    public struct Mappings: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflowscheme.Update {
    public var mappings: Atlassian.Jira.Path.Workflowscheme.Update.Mappings { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflowscheme.Update.Mappings {
    public func callAsFunction(
        id: String,
        workflowsForIssueTypes: [Atlassian.Jira.WorkflowSchemeAssociation],
        defaultWorkflowId: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowSchemeUpdateRequiredMappingsResponse {
        try await self.contract.workflowscheme.update.mappings(
            AtlassianJiraContracts4.Workflowscheme.Update.Mappings.RequestValues.CallAsFunction(id: id, workflowsForIssueTypes: workflowsForIssueTypes, defaultWorkflowId: defaultWorkflowId)
        )
    }
}
