public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.NotificationschemeStep {
    public struct NotificationStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let notificationSchemeId: String
        package let notificationId: String
    }
}

extension Atlassian.Jira.Path.NotificationschemeStep {
    public func notification(_ notificationId: String) -> Atlassian.Jira.Path.NotificationschemeStep.NotificationStep {
        .init(contract: contract, notificationSchemeId: notificationSchemeId, notificationId: notificationId)
    }
}

extension Atlassian.Jira.Path.NotificationschemeStep.NotificationStep {
    public func delete() async throws(Atlassian.Jira.Failure) {
        try await self.contract.notificationscheme.notification.delete(notificationSchemeId: self.notificationSchemeId, notificationId: self.notificationId)
    }
}
