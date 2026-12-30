import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Fieldconfigurationscheme {
    public struct Mapping: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Fieldconfigurationscheme {
    public var mapping: Atlassian.Jira.Path.Fieldconfigurationscheme.Mapping { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Fieldconfigurationscheme.Mapping {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        startAt: Int64? = nil,
        maxResults: Int32? = nil,
        fieldConfigurationSchemeId: [Int64]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationIssueTypeItemPage {
        try await self.contract.fieldconfigurationscheme.mapping.list(
            AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Request.ListQuery(startAt: startAt, maxResults: maxResults, fieldConfigurationSchemeId: fieldConfigurationSchemeId)
        )
    }
}
