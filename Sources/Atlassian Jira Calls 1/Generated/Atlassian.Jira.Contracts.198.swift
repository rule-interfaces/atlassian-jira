import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectTemplate {
    public struct LiveTemplate: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.ProjectTemplate {
    public var liveTemplate: Atlassian.Jira.Path.ProjectTemplate.LiveTemplate { .init(contract: contract) }
}

extension Atlassian.Jira.Path.ProjectTemplate.LiveTemplate {
    public func get(projectId: String? = nil, templateKey: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectTemplateModel {
        try await self.contract.projectTemplate.liveTemplate.get(AtlassianJiraContracts3.ProjectTemplate.LiveTemplate.Request.GetQuery(projectId: projectId, templateKey: templateKey))
    }
}
