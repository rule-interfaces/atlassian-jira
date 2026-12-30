import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Issue.Limit.Adf {
    public struct Report: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue.Limit.Adf {
    public var report: Atlassian.Jira.Path.Issue.Limit.Adf.Report { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue.Limit.Adf.Report {
    public func get(isReturningKeys: Bool? = nil, fieldType: [String]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLimitReportResponse {
        try await self.contract.issue.limit.adf.report.get(AtlassianJiraContracts2.Issue.Limit.Adf.Report.Request.GetQuery(isReturningKeys: isReturningKeys, fieldType: fieldType))
    }
}
