public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep.Context {
    public struct DefaultValue: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep.Context {
    public var defaultValue: Atlassian.Jira.Path.FieldStep.Context.DefaultValue { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep.Context.DefaultValue {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(contextId: [Int64]? = nil, startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldContextDefaultValuePage {
        try await self.contract.field.context.defaultValue.list(
            fieldId: self.fieldId,
            AtlassianJiraContracts1.Field.Context.DefaultValue.Request.ListQuery(contextId: contextId, startAt: startAt, maxResults: maxResults)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func set(defaultValues: [Atlassian.Jira.CustomFieldContextDefaultValue]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.field.context.defaultValue.set(fieldId: self.fieldId, AtlassianJiraContracts1.Field.Context.DefaultValue.Request.Set(defaultValues: defaultValues))
    }
}
