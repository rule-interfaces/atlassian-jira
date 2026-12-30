public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep {
    public struct ContextStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
        package let contextId: Int64
    }
}

extension Atlassian.Jira.Path.FieldStep {
    public func context(_ contextId: Int64) -> Atlassian.Jira.Path.FieldStep.ContextStep { .init(contract: contract, fieldId: fieldId, contextId: contextId) }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep {
    public func update(description: String? = nil, name: String? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.field.context.update(fieldId: self.fieldId, contextId: self.contextId, AtlassianJiraContracts1.Field.Context.Request.Update(description: description, name: name))
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.field.context.delete(fieldId: self.fieldId, contextId: self.contextId) }
}
