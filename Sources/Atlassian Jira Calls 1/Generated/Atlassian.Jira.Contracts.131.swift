import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.Issuesecurityschemes {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issuesecurityschemes {
    public var project: Atlassian.Jira.Path.Issuesecurityschemes.Project { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuesecurityschemes.Project {
    public func list(
        startAt: String? = nil,
        maxResults: String? = nil,
        issueSecuritySchemeId: [String]? = nil,
        projectId: [String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueSecuritySchemeToProjectMappingPage {
        try await self.contract.issuesecurityschemes.project.list(
            AtlassianJiraContracts2.Issuesecurityschemes.Project.Request.ListQuery(startAt: startAt, maxResults: maxResults, issueSecuritySchemeId: issueSecuritySchemeId, projectId: projectId)
        )
    }

    public func update(
        projectId: String,
        schemeId: String,
        oldToNewSecurityLevelMappings: [Atlassian.Jira.OldToNewSecurityLevelMappings]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfAny? {
        try await self.contract.issuesecurityschemes.project.update(
            AtlassianJiraContracts2.Issuesecurityschemes.Project.Request.Update(projectId: projectId, schemeId: schemeId, oldToNewSecurityLevelMappings: oldToNewSecurityLevelMappings)
        ).body
    }

    public func updateReply(
        projectId: String,
        schemeId: String,
        oldToNewSecurityLevelMappings: [Atlassian.Jira.OldToNewSecurityLevelMappings]? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?> {
        try await self.contract.issuesecurityschemes.project.update(
            AtlassianJiraContracts2.Issuesecurityschemes.Project.Request.Update(projectId: projectId, schemeId: schemeId, oldToNewSecurityLevelMappings: oldToNewSecurityLevelMappings)
        )
    }
}
