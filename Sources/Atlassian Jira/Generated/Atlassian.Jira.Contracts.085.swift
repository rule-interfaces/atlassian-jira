public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import JSON

extension Atlassian.Jira.Path.FieldStep {
    public struct OptionStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
        package let optionId: Int64
    }
}

extension Atlassian.Jira.Path.FieldStep {
    public func option(_ optionId: Int64) -> Atlassian.Jira.Path.FieldStep.OptionStep { .init(contract: contract, fieldId: fieldId, optionId: optionId) }
}

extension Atlassian.Jira.Path.FieldStep.OptionStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueFieldOption { try await self.contract.field.option.get(fieldId: self.fieldId, optionId: self.optionId) }

    public func update(
        id: Int64,
        value: String,
        config: Atlassian.Jira.IssueFieldOptionConfiguration? = nil,
        properties: JSON? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueFieldOption {
        try await self.contract.field.option.update(
            fieldId: self.fieldId,
            optionId: self.optionId,
            AtlassianJiraContracts1.Field.Option.Request.Update(id: id, value: value, config: config, properties: properties)
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.field.option.delete(fieldId: self.fieldId, optionId: self.optionId) }
}
