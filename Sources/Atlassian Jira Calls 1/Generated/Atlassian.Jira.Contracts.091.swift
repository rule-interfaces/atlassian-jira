public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Forge.Panel.Action {
    public struct Bulk: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Forge.Panel.Action {
    public var bulk: Atlassian.Jira.Path.Forge.Panel.Action.Bulk { .init(contract: contract) }
}
