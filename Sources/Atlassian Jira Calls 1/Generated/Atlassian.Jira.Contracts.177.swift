public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Policies {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Policies {
    public var project: Atlassian.Jira.Path.Policies.Project { .init(contract: contract) }
}
