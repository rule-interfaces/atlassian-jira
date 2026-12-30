public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issues {
    public struct Archive: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issues {
    public var archive: Atlassian.Jira.Path.Issues.Archive { .init(contract: contract) }
}
