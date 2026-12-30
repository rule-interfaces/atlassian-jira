public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Plans: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var plans: Atlassian.Jira.Path.Plans { .init(contract: contract) }
}
