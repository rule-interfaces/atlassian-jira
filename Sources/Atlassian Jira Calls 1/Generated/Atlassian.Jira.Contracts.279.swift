public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflow.Rule {
    public struct Config: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflow.Rule {
    public var config: Atlassian.Jira.Path.Workflow.Rule.Config { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflow.Rule.Config {
    public func list(
        types: [AtlassianJiraContracts4.Workflow.Rule.Config.Request.ListQuery.Types],
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        keys: [String]? = nil,
        workflowNames: [String]? = nil,
        withTags: [String]? = nil,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowTransitionRulesPage {
        try await self.contract.workflow.rule.config.list(
            AtlassianJiraContracts4.Workflow.Rule.Config.Request.ListQuery(
                types: types,
                startAt: startAt,
                maxResults: maxResults,
                keys: keys,
                workflowNames: workflowNames,
                withTags: withTags,
                expand: expand
            )
        )
    }

    public func update(workflows: [Atlassian.Jira.WorkflowTransitionRules]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowTransitionRulesUpdateErrors {
        try await self.contract.workflow.rule.config.update(AtlassianJiraContracts4.Workflow.Rule.Config.Request.Update(workflows: workflows))
    }
}
