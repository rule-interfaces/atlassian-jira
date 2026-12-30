public import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.Config.Fieldschemes.Fields {
    public struct Parameters: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Config.Fieldschemes.Fields {
    public var parameters: Atlassian.Jira.Path.Config.Fieldschemes.Fields.Parameters { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Config.Fieldschemes.Fields.Parameters {
    public func update(_ request: [String: [Atlassian.Jira.UpdateFieldSchemeParametersRequest]]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UpdateFieldSchemeParametersResponse? {
        try await self.contract.config.fieldschemes.fields.parameters.update(request).body
    }

    public func delete() async throws(Atlassian.Jira.Failure) -> AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Reply.DeleteReply {
        try await self.contract.config.fieldschemes.fields.parameters.delete().body
    }

    public func updateReply(
        _ request: [String: [Atlassian.Jira.UpdateFieldSchemeParametersRequest]]
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.UpdateFieldSchemeParametersResponse?> {
        try await self.contract.config.fieldschemes.fields.parameters.update(request)
    }

    public func deleteReply() async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Reply.DeleteReply> {
        try await self.contract.config.fieldschemes.fields.parameters.delete()
    }
}
