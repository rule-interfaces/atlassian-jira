import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.Config.Fieldschemes {
    public struct Projects: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Config.Fieldschemes {
    public var projects: Atlassian.Jira.Path.Config.Fieldschemes.Projects { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Config.Fieldschemes.Projects {
    public func list(projectId: [Int64], startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetProjectsWithFieldSchemesResponsePage {
        try await self.contract.config.fieldschemes.projects.list(
            AtlassianJiraContracts1.Config.Fieldschemes.Projects.Request.ListQuery(projectId: projectId, startAt: startAt, maxResults: maxResults)
        )
    }

    public func update(_ request: [String: Atlassian.Jira.FieldSchemeToProjectsRequest]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldSchemeToProjectsResponse? {
        try await self.contract.config.fieldschemes.projects.update(request).body
    }

    public func updateReply(
        _ request: [String: Atlassian.Jira.FieldSchemeToProjectsRequest]
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.FieldSchemeToProjectsResponse?> {
        try await self.contract.config.fieldschemes.projects.update(request)
    }
}
