public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Forge {
    public struct Panel: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Forge {
    public var panel: Atlassian.Jira.Path.Forge.Panel { .init(contract: contract) }
}
