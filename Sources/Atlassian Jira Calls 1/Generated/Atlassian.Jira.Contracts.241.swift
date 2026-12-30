public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2 {
    public struct Owner: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let type: String
    }
}

extension Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2 {
    public var owner: Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2.Owner { .init(contract: contract, type: type) }
}
