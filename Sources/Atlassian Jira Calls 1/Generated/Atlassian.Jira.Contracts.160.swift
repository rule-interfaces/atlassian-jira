import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira.Path {
    public struct Notificationscheme: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var notificationscheme: Atlassian.Jira.Path.Notificationscheme { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Notificationscheme {
    public func list(
        startAt: String? = nil,
        maxResults: String? = nil,
        id: [String]? = nil,
        projectId: [String]? = nil,
        onlyDefault: Bool? = nil,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.NotificationSchemePage {
        try await self.contract.notificationscheme.list(
            AtlassianJiraContracts3.Notificationscheme.Request.ListQuery(startAt: startAt, maxResults: maxResults, id: id, projectId: projectId, onlyDefault: onlyDefault, expand: expand)
        )
    }

    public func create(
        name: String,
        description: String? = nil,
        notificationSchemeEvents: [Atlassian.Jira.NotificationSchemeEventDetails]? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.NotificationSchemeId {
        try await self.contract.notificationscheme.create(
            AtlassianJiraContracts3.Notificationscheme.Request.Create(name: name, description: description, notificationSchemeEvents: notificationSchemeEvents, additional: additional)
        )
    }
}
