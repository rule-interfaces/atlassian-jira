public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Instance: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var instance: Atlassian.Jira.Path.Instance { .init(contract: contract) }
}
