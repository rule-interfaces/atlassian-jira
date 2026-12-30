import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflow.Rule.Config {
    public struct Delete: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflow.Rule.Config {
    public var delete: Atlassian.Jira.Path.Workflow.Rule.Config.Delete { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflow.Rule.Config.Delete {
    public func callAsFunction(workflows: [Atlassian.Jira.WorkflowTransitionRulesDetails]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowTransitionRulesUpdateErrors {
        try await self.contract.workflow.rule.config.delete(AtlassianJiraContracts4.Workflow.Rule.Config.Delete.RequestValues.CallAsFunction(workflows: workflows))
    }
}
