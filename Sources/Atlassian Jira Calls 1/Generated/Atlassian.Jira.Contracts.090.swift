public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Forge.Panel {
    public struct Action: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Forge.Panel {
    public var action: Atlassian.Jira.Path.Forge.Panel.Action { .init(contract: contract) }
}
