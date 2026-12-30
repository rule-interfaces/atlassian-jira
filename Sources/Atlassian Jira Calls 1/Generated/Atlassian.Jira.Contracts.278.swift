public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Workflow {
    public struct Rule: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflow {
    public var rule: Atlassian.Jira.Path.Workflow.Rule { .init(contract: contract) }
}
