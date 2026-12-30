public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Avatar: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var avatar: Atlassian.Jira.Path.Avatar { .init(contract: contract) }
}
