public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User {
    public struct Assignable: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User {
    public var assignable: Atlassian.Jira.Path.User.Assignable { .init(contract: contract) }
}
