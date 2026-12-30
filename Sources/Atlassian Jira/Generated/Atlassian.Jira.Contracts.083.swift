public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep.ContextStep {
    public struct OptionStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
        package let contextId: Int64
        package let optionId: Int64
    }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep {
    public func option(_ optionId: Int64) -> Atlassian.Jira.Path.FieldStep.ContextStep.OptionStep { .init(contract: contract, fieldId: fieldId, contextId: contextId, optionId: optionId) }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep.OptionStep {
    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.field.context.option.delete(fieldId: self.fieldId, contextId: self.contextId, optionId: self.optionId) }
}
