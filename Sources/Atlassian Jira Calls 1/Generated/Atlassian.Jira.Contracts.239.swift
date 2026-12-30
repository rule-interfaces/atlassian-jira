public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Byte
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.UniversalAvatar.View {
    public struct TypeStep2: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let type: String
    }
}

extension Atlassian.Jira.Path.UniversalAvatar.View {
    public func type(_ type: String) -> Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2 { .init(contract: contract, type: type) }
}

extension Atlassian.Jira.Path.UniversalAvatar.View.TypeStep2 {
    public func get(
        size: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Request.GetQuery.Size? = nil,
        format: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Request.GetQuery.Format? = nil
    ) async throws(Atlassian.Jira.Failure) -> [Byte] {
        try await self.contract.universalAvatar.view.typeValue.get(type: self.type, AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Request.GetQuery(size: size, format: format)).body
    }

    public func getReply(
        size: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Request.GetQuery.Size? = nil,
        format: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Request.GetQuery.Format? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Reply.GetHeaders, [Byte]> {
        try await self.contract.universalAvatar.view.typeValue.get(type: self.type, AtlassianJiraContracts4.UniversalAvatar.View.TypeValue.Request.GetQuery(size: size, format: format))
    }
}
