import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issuetypescreenscheme {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issuetypescreenscheme {
    public var project: Atlassian.Jira.Path.Issuetypescreenscheme.Project { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuetypescreenscheme.Project {
    public func list(projectId: [Int64], startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeScreenSchemesProjectsPage {
        try await self.contract.issuetypescreenscheme.project.list(
            AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request.ListQuery(projectId: projectId, startAt: startAt, maxResults: maxResults)
        )
    }

    public func set(issueTypeScreenSchemeId: String? = nil, projectId: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.issuetypescreenscheme.project.set(
            AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request.Set(issueTypeScreenSchemeId: issueTypeScreenSchemeId, projectId: projectId)
        )
    }
}
