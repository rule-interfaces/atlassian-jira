public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Byte
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2 {
    public struct AvatarStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let type: String
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2 {
    public func avatar(_ id: Int64) -> Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2.AvatarStep { .init(contract: contract, type: type, id: id) }
}

extension Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2.AvatarStep {
    public func get(
        size: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery.Size? = nil,
        format: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery.Format? = nil
    ) async throws(Atlassian.Jira.Failure) -> [Byte] {
        try await self.contract.universalAvatar.view.typeValue.avatar.get(
            type: self.type,
            id: self.id,
            AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery(size: size, format: format)
        ).body
    }

    public func getReply(
        size: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery.Size? = nil,
        format: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery.Format? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Reply.GetHeaders, [Byte]> {
        try await self.contract.universalAvatar.view.typeValue.avatar.get(
            type: self.type,
            id: self.id,
            AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Avatar.Request.GetQuery(size: size, format: format)
        )
    }
}
