public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectStep {
    public struct Notificationscheme: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let projectIdOrKey: String
    }
}

extension Atlassian.Jira.Path.ProjectStep {
    public var notificationscheme: Atlassian.Jira.Path.ProjectStep.Notificationscheme { .init(contract: contract, projectIdOrKey: projectIdOrKey) }
}

extension Atlassian.Jira.Path.ProjectStep.Notificationscheme {
    public func get(expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.NotificationScheme {
        try await self.contract.project.notificationscheme.get(projectIdOrKey: self.projectIdOrKey, AtlassianJiraContracts3.Project.Notificationscheme.Request.GetQuery(expand: expand))
    }
}
