public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.UniversalAvatar {
    public struct TypeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.UniversalAvatar {
    public var type: Atlassian.Jira.Path.UniversalAvatar.TypeStep { .init(contract: contract) }
}
