public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.FieldStep.ContextStep {
    public struct Option: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
        package let contextId: Int64
    }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep {
    public var option: Atlassian.Jira.Path.FieldStep.ContextStep.Option { .init(contract: contract, fieldId: fieldId, contextId: contextId) }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep.Option {
    public func list(
        optionId: Int64? = nil,
        query: String? = nil,
        onlyOptions: Bool? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldContextOptionPage {
        try await self.contract.field.context.option.list(
            fieldId: self.fieldId,
            contextId: self.contextId,
            AtlassianJiraContracts1.Field.Context.Option.Request.ListQuery(optionId: optionId, query: query, onlyOptions: onlyOptions, startAt: startAt, maxResults: maxResults)
        )
    }

    public func create(options: [Atlassian.Jira.CustomFieldOptionCreate]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldCreatedContextOptionsList {
        try await self.contract.field.context.option.create(fieldId: self.fieldId, contextId: self.contextId, AtlassianJiraContracts1.Field.Context.Option.Request.Create(options: options))
    }

    public func update(options: [Atlassian.Jira.CustomFieldOptionUpdate]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldUpdatedContextOptionsList {
        try await self.contract.field.context.option.update(fieldId: self.fieldId, contextId: self.contextId, AtlassianJiraContracts1.Field.Context.Option.Request.Update(options: options))
    }
}
