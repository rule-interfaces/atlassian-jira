import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Fieldconfigurationscheme {
    public struct Project: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Fieldconfigurationscheme {
    public var project: Atlassian.Jira.Path.Fieldconfigurationscheme.Project { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Fieldconfigurationscheme.Project {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(projectId: [Int64], startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationSchemeProjectsPage {
        try await self.contract.fieldconfigurationscheme.project.list(
            AtlassianJiraContracts1.Fieldconfigurationscheme.Project.Request.ListQuery(projectId: projectId, startAt: startAt, maxResults: maxResults)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func set(projectId: String, fieldConfigurationSchemeId: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.fieldconfigurationscheme.project.set(
            AtlassianJiraContracts1.Fieldconfigurationscheme.Project.Request.Set(projectId: projectId, fieldConfigurationSchemeId: fieldConfigurationSchemeId)
        )
    }
}
