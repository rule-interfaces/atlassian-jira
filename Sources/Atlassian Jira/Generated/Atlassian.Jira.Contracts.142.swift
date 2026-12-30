public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import JSON

extension Atlassian.Jira.Path {
    public struct NotificationschemeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let notificationSchemeId: String
    }
}

extension Atlassian.Jira.Path {
    public func notificationscheme(_ notificationSchemeId: String) -> Atlassian.Jira.Path.NotificationschemeStep { .init(contract: contract, notificationSchemeId: notificationSchemeId) }
}

extension Atlassian.Jira.Path.NotificationschemeStep {
    public func get(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.NotificationScheme {
        try await self.contract.notificationscheme.get(notificationSchemeId: self.notificationSchemeId, AtlassianJiraContracts3.Notificationscheme.Request.GetQuery(expand: expand))
    }

    public func update(description: String? = nil, name: String? = nil, additional: [String: JSON] = [:]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.notificationscheme.update(
            notificationSchemeId: self.notificationSchemeId,
            AtlassianJiraContracts3.Notificationscheme.Request.Update(description: description, name: name, additional: additional)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.notificationscheme.delete(notificationSchemeId: self.notificationSchemeId) }
}
