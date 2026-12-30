import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.Config.Fieldschemes {
    public struct Fields: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Config.Fieldschemes {
    public var fields: Atlassian.Jira.Path.Config.Fieldschemes.Fields { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Config.Fieldschemes.Fields {
    public func update(_ request: [String: [Atlassian.Jira.UpdateFieldAssociationsRequestItem]]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldSchemeToFieldsResponse? {
        try await self.contract.config.fieldschemes.fields.update(request).body
    }

    public func delete() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.MinimalFieldSchemeToFieldsResponse? { try await self.contract.config.fieldschemes.fields.delete().body }

    public func updateReply(
        _ request: [String: [Atlassian.Jira.UpdateFieldAssociationsRequestItem]]
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.FieldSchemeToFieldsResponse?> {
        try await self.contract.config.fieldschemes.fields.update(request)
    }

    public func deleteReply() async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.MinimalFieldSchemeToFieldsResponse?> {
        try await self.contract.config.fieldschemes.fields.delete()
    }
}
