public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.StatusesStep {
    public struct ProjectUsages: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let statusId: String
    }
}

extension Atlassian.Jira.Path.StatusesStep {
    public var projectUsages: Atlassian.Jira.Path.StatusesStep.ProjectUsages { .init(contract: contract, statusId: statusId) }
}

extension Atlassian.Jira.Path.StatusesStep.ProjectUsages {
    public func get(nextPageToken: String? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.StatusProjectUsageDTO {
        try await self.contract.statuses.projectUsages.get(
            statusId: self.statusId,
            AtlassianJiraContracts4.Statuses.ProjectUsages.Request.GetQuery(nextPageToken: nextPageToken, maxResults: maxResults)
        )
    }
}
