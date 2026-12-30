public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep.Context {
    public struct DefaultValues: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep.Context {
    public var defaultValues: Atlassian.Jira.Path.FieldStep.Context.DefaultValues { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep.Context.DefaultValues {
    public func list(
        contextId: [Int64]? = nil,
        issueTypeId: [String]? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContextDefaultValuesPage {
        try await self.contract.field.context.defaultValues.list(
            fieldId: self.fieldId,
            AtlassianJiraContracts1.Field.Context.DefaultValues.Request.ListQuery(contextId: contextId, issueTypeId: issueTypeId, startAt: startAt, maxResults: maxResults)
        )
    }

    public func set(contexts: [Atlassian.Jira.ContextDefaultValueUpdate]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.field.context.defaultValues.set(fieldId: self.fieldId, AtlassianJiraContracts1.Field.Context.DefaultValues.Request.Set(contexts: contexts))
    }
}
