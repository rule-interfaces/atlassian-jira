public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.UniversalAvatar {
    public struct TypeStep2: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let type: String
    }
}

extension Atlassian.Jira.Path.UniversalAvatar {
    public func type(_ type: String) -> Atlassian.Jira.Path.UniversalAvatar.TypeStep2 { .init(contract: contract, type: type) }
}
