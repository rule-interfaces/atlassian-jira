public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct License: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var license: Atlassian.Jira.Path.License { .init(contract: contract) }
}
