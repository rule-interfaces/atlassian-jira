public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Worklog {
    public struct Updated: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Worklog {
    public var updated: Atlassian.Jira.Path.Worklog.Updated { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Worklog.Updated {
    public func list(since: Int64? = nil, expand: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ChangedWorklogs {
        try await self.contract.worklog.updated.list(AtlassianJiraContracts4.Worklog.Updated.Request.ListQuery(since: since, expand: expand))
    }
}
