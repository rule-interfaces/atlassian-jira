public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.UniversalAvatar.TypeStep2.OwnerStep {
    public struct Avatar: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let type: String
        package let entityId: String
    }
}

extension Atlassian.Jira.Path.UniversalAvatar.TypeStep2.OwnerStep {
    public var avatar: Atlassian.Jira.Path.UniversalAvatar.TypeStep2.OwnerStep.Avatar { .init(contract: contract, type: type, entityId: entityId) }
}
