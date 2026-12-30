import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct UiModifications: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var uiModifications: Atlassian.Jira.Path.UiModifications { .init(contract: contract) }
}

extension Atlassian.Jira.Path.UiModifications {
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil, expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UiModificationDetailsPage {
        try await self.contract.uiModifications.list(AtlassianJiraContracts4.UiModifications.Request.ListQuery(startAt: startAt, maxResults: maxResults, expand: expand))
    }

    public func create(
        name: String,
        contexts: [Atlassian.Jira.UiModificationContextDetails]? = nil,
        data: String? = nil,
        description: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UiModificationIdentifiers {
        try await self.contract.uiModifications.create(AtlassianJiraContracts4.UiModifications.Request.Create(name: name, contexts: contexts, data: data, description: description))
    }
}
