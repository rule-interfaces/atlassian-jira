import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path {
    public struct ProjectTemplate: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var projectTemplate: Atlassian.Jira.Path.ProjectTemplate { .init(contract: contract) }
}

extension Atlassian.Jira.Path.ProjectTemplate {
    public func create(details: Atlassian.Jira.CustomTemplatesProjectDetails? = nil, template: Atlassian.Jira.CustomTemplateRequest? = nil) async throws(Atlassian.Jira.Failure) {
        _ = try await self.contract.projectTemplate.create(AtlassianJiraContracts3.ProjectTemplate.Request.Create(details: details, template: template))
    }

    public func createReply(
        details: Atlassian.Jira.CustomTemplatesProjectDetails? = nil,
        template: Atlassian.Jira.CustomTemplateRequest? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.projectTemplate.create(AtlassianJiraContracts3.ProjectTemplate.Request.Create(details: details, template: template))
    }
}
