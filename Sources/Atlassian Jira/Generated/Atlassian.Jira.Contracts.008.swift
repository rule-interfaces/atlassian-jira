public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Worklog {
    public struct List: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Worklog {
    public var list: Atlassian.Jira.Path.Worklog.List { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Worklog.List {
    public func callAsFunction(ids: [Int64], expand: String? = nil) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Worklog] {
        try await self.contract.worklog.list(
            AtlassianJiraContracts4.Worklog.List.RequestValues.CallAsFunctionQuery(expand: expand),
            AtlassianJiraContracts4.Worklog.List.RequestValues.CallAsFunction(ids: ids)
        )
    }
}
