public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct UniversalAvatar: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var universalAvatar: Atlassian.Jira.Path.UniversalAvatar { .init(contract: contract) }
}
