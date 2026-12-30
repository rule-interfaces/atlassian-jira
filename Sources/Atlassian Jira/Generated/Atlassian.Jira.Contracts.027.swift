public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.AddonsStep {
    public struct PropertiesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let addonKey: String
        package let propertyKey: String
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.AddonsStep {
    public func properties(_ propertyKey: String) -> Atlassian.Jira.Path.Rest.AtlassianConnect.V1.AddonsStep.PropertiesStep { .init(contract: contract, addonKey: addonKey, propertyKey: propertyKey) }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.AddonsStep.PropertiesStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.EntityProperty {
        try await self.contract.rest.atlassianConnect.v1.addons.properties.get(addonKey: self.addonKey, propertyKey: self.propertyKey)
    }

    public func update(_ request: JSON) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.OperationMessage {
        try await self.contract.rest.atlassianConnect.v1.addons.properties.update(addonKey: self.addonKey, propertyKey: self.propertyKey, request).body
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.rest.atlassianConnect.v1.addons.properties.delete(addonKey: self.addonKey, propertyKey: self.propertyKey) }

    public func updateReply(_ request: JSON) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.OperationMessage> {
        try await self.contract.rest.atlassianConnect.v1.addons.properties.update(addonKey: self.addonKey, propertyKey: self.propertyKey, request)
    }
}
