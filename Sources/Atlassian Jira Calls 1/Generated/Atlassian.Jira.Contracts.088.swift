public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Forge: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var forge: Atlassian.Jira.Path.Forge { .init(contract: contract) }
}
