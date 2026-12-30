public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep.ContextStep.Issuetype {
    public struct Remove: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
        package let contextId: Int64
    }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep.Issuetype {
    public var remove: Atlassian.Jira.Path.FieldStep.ContextStep.Issuetype.Remove { .init(contract: contract, fieldId: fieldId, contextId: contextId) }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep.Issuetype.Remove {
    public func callAsFunction(issueTypeIds: [String]) async throws(Atlassian.Jira.Failure) {
        try await self.contract.field.context.issuetype.remove(
            fieldId: self.fieldId,
            contextId: self.contextId,
            AtlassianJiraContracts1.Field.Context.Issuetype.Remove.RequestValues.CallAsFunction(issueTypeIds: issueTypeIds)
        )
    }
}
