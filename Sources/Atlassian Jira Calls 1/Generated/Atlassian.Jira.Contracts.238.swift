public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.UniversalAvatar.View {
    public struct TypeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.UniversalAvatar.View {
    public var type: Atlassian.Jira.Path.UniversalAvatar.View.TypeStep { .init(contract: contract) }
}
