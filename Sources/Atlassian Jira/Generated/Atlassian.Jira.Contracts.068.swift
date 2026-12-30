public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.FieldStep.Context {
    public struct Mapping: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep.Context {
    public var mapping: Atlassian.Jira.Path.FieldStep.Context.Mapping { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep.Context.Mapping {
    public func list(
        mappings: [Atlassian.Jira.ProjectIssueTypeMapping],
        startAt: Int64? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContextForProjectAndIssueTypePage {
        try await self.contract.field.context.mapping.list(
            fieldId: self.fieldId,
            AtlassianJiraContracts1.Field.Context.Mapping.Request.ListQuery(startAt: startAt, maxResults: maxResults),
            AtlassianJiraContracts1.Field.Context.Mapping.Request.List(mappings: mappings)
        )
    }
}
