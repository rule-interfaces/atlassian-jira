import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira.Path.Issues.Archive {
    public struct Export: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issues.Archive {
    public var export: Atlassian.Jira.Path.Issues.Archive.Export { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issues.Archive.Export {
    public func callAsFunction(
        archivedBy: [String]? = nil,
        archivedDateRange: Atlassian.Jira.DateRangeFilterRequest? = nil,
        issueTypes: [String]? = nil,
        projects: [String]? = nil,
        reporters: [String]? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ExportArchivedIssuesTaskProgressResponse {
        try await self.contract.issues.archive.export(
            AtlassianJiraContracts2.Issues.Archive.Export.RequestValues.CallAsFunction(
                archivedBy: archivedBy,
                archivedDateRange: archivedDateRange,
                issueTypes: issueTypes,
                projects: projects,
                reporters: reporters,
                additional: additional
            )
        )
    }
}
