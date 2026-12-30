import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.ProjectTemplate {
    public struct SaveTemplate: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.ProjectTemplate {
    public var saveTemplate: Atlassian.Jira.Path.ProjectTemplate.SaveTemplate { .init(contract: contract) }
}

extension Atlassian.Jira.Path.ProjectTemplate.SaveTemplate {
    public func callAsFunction(
        templateDescription: String? = nil,
        templateFromProjectRequest: Atlassian.Jira.SaveProjectTemplateRequest? = nil,
        templateName: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SaveTemplateResponse {
        try await self.contract.projectTemplate.saveTemplate(
            AtlassianJiraContracts3.ProjectTemplate.SaveTemplate.RequestValues.CallAsFunction(
                templateDescription: templateDescription,
                templateFromProjectRequest: templateFromProjectRequest,
                templateName: templateName
            )
        )
    }
}
