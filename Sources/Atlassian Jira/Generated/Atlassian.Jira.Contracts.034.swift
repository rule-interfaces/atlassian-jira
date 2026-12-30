public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.Rest.Forge.V1.App {
    public struct PropertiesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let propertyKey: String
    }
}

extension Atlassian.Jira.Path.Rest.Forge.V1.App {
    public func properties(_ propertyKey: String) -> Atlassian.Jira.Path.Rest.Forge.V1.App.PropertiesStep { .init(contract: contract, propertyKey: propertyKey) }
}

extension Atlassian.Jira.Path.Rest.Forge.V1.App.PropertiesStep {
    public func get() async throws(Atlassian.Jira.Failure) -> AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Reply.Get {
        try await self.contract.rest.forge.v1.app.properties.get(propertyKey: self.propertyKey)
    }

    public func update(_ request: JSON) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.OperationMessage {
        try await self.contract.rest.forge.v1.app.properties.update(propertyKey: self.propertyKey, request).body
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.rest.forge.v1.app.properties.delete(propertyKey: self.propertyKey) }

    public func updateReply(_ request: JSON) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.OperationMessage> {
        try await self.contract.rest.forge.v1.app.properties.update(propertyKey: self.propertyKey, request)
    }
}
