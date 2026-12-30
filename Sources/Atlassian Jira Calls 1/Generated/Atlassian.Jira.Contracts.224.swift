public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Securitylevel: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var securitylevel: Atlassian.Jira.Path.Securitylevel { .init(contract: contract) }
}
