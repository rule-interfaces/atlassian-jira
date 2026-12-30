public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Issues: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var issues: Atlassian.Jira.Path.Issues { .init(contract: contract) }
}
