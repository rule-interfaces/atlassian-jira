public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep.ContextStep {
    public struct Issuetype: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
        package let contextId: Int64
    }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep {
    public var issuetype: Atlassian.Jira.Path.FieldStep.ContextStep.Issuetype { .init(contract: contract, fieldId: fieldId, contextId: contextId) }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep.Issuetype {
    public func update(isAnyIssueType: Bool? = nil, issueTypeIds: [String?]? = nil) async throws(Atlassian.Jira.Failure) {
        try await self.contract.field.context.issuetype.update(
            fieldId: self.fieldId,
            contextId: self.contextId,
            AtlassianJiraContracts1.Field.Context.Issuetype.Request.Update(isAnyIssueType: isAnyIssueType, issueTypeIds: issueTypeIds)
        )
    }
}
