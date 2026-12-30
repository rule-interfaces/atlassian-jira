public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Priorityscheme {
    public struct Priorities: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Priorityscheme {
    public var priorities: Atlassian.Jira.Path.Priorityscheme.Priorities { .init(contract: contract) }
}
