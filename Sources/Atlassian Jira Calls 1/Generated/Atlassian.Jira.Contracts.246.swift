public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router

extension Atlassian.Jira.Path.UniversalAvatar.TypeStep2 {
    public struct OwnerStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let type: String
        package let entityId: String
    }
}

extension Atlassian.Jira.Path.UniversalAvatar.TypeStep2 {
    public func owner(_ entityId: String) -> Atlassian.Jira.Path.UniversalAvatar.TypeStep2.OwnerStep { .init(contract: contract, type: type, entityId: entityId) }
}

extension Atlassian.Jira.Path.UniversalAvatar.TypeStep2.OwnerStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Avatars { try await self.contract.universalAvatar.typeValue.owner.get(type: self.type, entityId: self.entityId) }

    public func create(_ query: AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Avatar {
        try await self.contract.universalAvatar.typeValue.owner.create(type: self.type, entityId: self.entityId, query, request)
    }
}
