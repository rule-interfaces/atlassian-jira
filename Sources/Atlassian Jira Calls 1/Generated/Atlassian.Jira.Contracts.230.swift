import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct Statuses: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var statuses: Atlassian.Jira.Path.Statuses { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Statuses {
    public func list(id: [String]) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.JiraStatus] {
        try await self.contract.statuses.list(AtlassianJiraContracts4.Statuses.Request.ListQuery(id: id))
    }

    public func create(scope: Atlassian.Jira.StatusScope, statuses: [Atlassian.Jira.StatusCreate]) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.JiraStatus] {
        try await self.contract.statuses.create(AtlassianJiraContracts4.Statuses.Request.Create(scope: scope, statuses: statuses))
    }

    public func update(statuses: [Atlassian.Jira.StatusUpdate]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.statuses.update(AtlassianJiraContracts4.Statuses.Request.Update(statuses: statuses))
    }

    public func delete(id: [String]) async throws(Atlassian.Jira.Failure) { try await self.contract.statuses.delete(AtlassianJiraContracts4.Statuses.Request.DeleteQuery(id: id)) }
}
