public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Comment: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var comment: Atlassian.Jira.Path.Comment { .init(contract: contract) }
}
