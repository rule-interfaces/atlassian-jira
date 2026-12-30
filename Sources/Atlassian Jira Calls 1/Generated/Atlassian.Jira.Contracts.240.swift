public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2 {
    public struct Avatar: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let type: String
    }
}

extension Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2 {
    public var avatar: Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2.Avatar { .init(contract: contract, type: type) }
}
