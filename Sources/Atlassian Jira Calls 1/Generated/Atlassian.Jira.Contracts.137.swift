import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issuetypescheme {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issuetypescheme {
    public var project: Atlassian.Jira.Path.Issuetypescheme.Project { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuetypescheme.Project {
    public func list(projectId: [Int64], startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeSchemeProjectsPage {
        try await self.contract.issuetypescheme.project.list(AtlassianJiraContracts2.Issuetypescheme.Project.Request.ListQuery(projectId: projectId, startAt: startAt, maxResults: maxResults))
    }

    public func set(issueTypeSchemeId: String, projectId: String) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuetypescheme.project.set(AtlassianJiraContracts2.Issuetypescheme.Project.Request.Set(issueTypeSchemeId: issueTypeSchemeId, projectId: projectId))
    }
}
