import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Notificationscheme {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Notificationscheme {
    public var project: Atlassian.Jira.Path.Notificationscheme.Project { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Notificationscheme.Project {
    public func list(
        startAt: String? = nil,
        maxResults: String? = nil,
        notificationSchemeId: [String]? = nil,
        projectId: [String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.NotificationSchemeAndProjectMappingPage {
        try await self.contract.notificationscheme.project.list(
            AtlassianJiraContracts3.Notificationscheme.Project.Request.ListQuery(startAt: startAt, maxResults: maxResults, notificationSchemeId: notificationSchemeId, projectId: projectId)
        )
    }
}
