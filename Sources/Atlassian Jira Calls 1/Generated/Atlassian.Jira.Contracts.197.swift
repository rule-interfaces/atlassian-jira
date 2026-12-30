import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.ProjectTemplate {
    public struct EditTemplate: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.ProjectTemplate {
    public var editTemplate: Atlassian.Jira.Path.ProjectTemplate.EditTemplate { .init(contract: contract) }
}

extension Atlassian.Jira.Path.ProjectTemplate.EditTemplate {
    public func callAsFunction(
        templateDescription: String? = nil,
        templateGenerationOptions: Atlassian.Jira.CustomTemplateOptions? = nil,
        templateKey: String? = nil,
        templateName: String? = nil
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.projectTemplate.editTemplate(
            AtlassianJiraContracts3.ProjectTemplate.EditTemplate.RequestValues.CallAsFunction(
                templateDescription: templateDescription,
                templateGenerationOptions: templateGenerationOptions,
                templateKey: templateKey,
                templateName: templateName
            )
        )
    }
}
