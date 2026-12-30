public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Worklog {
    public struct Deleted: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Worklog {
    public var deleted: Atlassian.Jira.Path.Worklog.Deleted { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Worklog.Deleted {
    public func list(since: Int64? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ChangedWorklogs {
        try await self.contract.worklog.deleted.list(AtlassianJiraContracts4.Worklog.Deleted.Request.ListQuery(since: since))
    }
}
