public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User {
    public struct Permission: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User {
    public var permission: Atlassian.Jira.Path.User.Permission { .init(contract: contract) }
}
