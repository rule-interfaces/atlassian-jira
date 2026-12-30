public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Projects: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var projects: Atlassian.Jira.Path.Projects { .init(contract: contract) }
}
