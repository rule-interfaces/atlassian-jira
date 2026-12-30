public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.ProjectStep {
    public struct PropertiesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
        package let propertyKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public func properties(_ propertyKey: String) -> Atlassian.Jira.Path.ProjectStep.PropertiesStep { .init(contract: contract, projectIdOrKey: projectIdOrKey, propertyKey: propertyKey) }
}

extension Atlassian.Jira.Path.ProjectStep.PropertiesStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.EntityProperty {
        try await self.contract.project.properties.get(projectIdOrKey: self.projectIdOrKey, propertyKey: self.propertyKey)
    }

    public func set(_ request: JSON) async throws(Atlassian.Jira.Failure) {
        _ = try await self.contract.project.properties.set(projectIdOrKey: self.projectIdOrKey, propertyKey: self.propertyKey, request)
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.project.properties.delete(projectIdOrKey: self.projectIdOrKey, propertyKey: self.propertyKey) }

    public func setReply(_ request: JSON) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.project.properties.set(projectIdOrKey: self.projectIdOrKey, propertyKey: self.propertyKey, request)
    }
}
