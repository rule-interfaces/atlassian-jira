import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.UniversalAvatar.TypeStep2.OwnerStep {
    public struct AvatarStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let type: String
        package let entityId: String
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.UniversalAvatar.TypeStep2.OwnerStep {
    public func avatar(_ id: Int64) -> Atlassian.Jira.Path.UniversalAvatar.TypeStep2.OwnerStep.AvatarStep { .init(contract: contract, type: type, entityId: entityId, id: id) }
}

extension Atlassian.Jira.Path.UniversalAvatar.TypeStep2.OwnerStep.AvatarStep {
    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.universalAvatar.typeValue.owner.avatar.delete(type: self.type, entityId: self.entityId, id: self.id) }
}
