import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Issue.Limit {
    public struct Report: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue.Limit {
    public var report: Atlassian.Jira.Path.Issue.Limit.Report { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue.Limit.Report {
    public func get(isReturningKeys: Bool? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLimitReportResponse {
        try await self.contract.issue.limit.report.get(AtlassianJiraContracts2.Issue.Limit.Report.Request.GetQuery(isReturningKeys: isReturningKeys))
    }
}
