public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Byte
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2 {
    public struct OwnerStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let type: String
        package let entityId: String
    }
}

extension Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2 {
    public func owner(_ entityId: String) -> Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2.OwnerStep { .init(contract: contract, type: type, entityId: entityId) }
}

extension Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2.OwnerStep {
    public func get(
        size: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Owner.Request.GetQuery.Size? = nil,
        format: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Owner.Request.GetQuery.Format? = nil
    ) async throws(Atlassian.Jira.Failure) -> [Byte] {
        try await self.contract.universalAvatar.view.typeValue.owner.get(
            type: self.type,
            entityId: self.entityId,
            AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Owner.Request.GetQuery(size: size, format: format)
        ).body
    }

    public func getReply(
        size: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Owner.Request.GetQuery.Size? = nil,
        format: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Owner.Request.GetQuery.Format? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Owner.Reply.GetHeaders, [Byte]> {
        try await self.contract.universalAvatar.view.typeValue.owner.get(
            type: self.type,
            entityId: self.entityId,
            AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Owner.Request.GetQuery(size: size, format: format)
        )
    }
}
