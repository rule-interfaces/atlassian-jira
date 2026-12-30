import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Statuses {
    public struct ByNames: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Statuses {
    public var byNames: Atlassian.Jira.Path.Statuses.ByNames { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Statuses.ByNames {
    public func list(name: [String], projectId: String? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.JiraStatus] {
        try await self.contract.statuses.byNames.list(AtlassianJiraContracts4.Statuses.ByNames.Request.ListQuery(name: name, projectId: projectId))
    }
}
