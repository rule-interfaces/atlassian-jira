public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import JSON

extension Atlassian.Jira.Path.NotificationschemeStep {
    public struct Notification: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let notificationSchemeId: String
    }
}

extension Atlassian.Jira.Path.NotificationschemeStep {
    public var notification: Atlassian.Jira.Path.NotificationschemeStep.Notification { .init(contract: contract, notificationSchemeId: notificationSchemeId) }
}

extension Atlassian.Jira.Path.NotificationschemeStep.Notification {
    public func update(notificationSchemeEvents: [Atlassian.Jira.NotificationSchemeEventDetails], additional: [String: JSON] = [:]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.notificationscheme.notification.update(
            notificationSchemeId: self.notificationSchemeId,
            AtlassianJiraContracts3.Notificationscheme.Notification.Request.Update(notificationSchemeEvents: notificationSchemeEvents, additional: additional)
        )
    }
}
