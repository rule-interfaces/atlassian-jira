public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.FieldStep {
    public struct Context: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep {
    public var context: Atlassian.Jira.Path.FieldStep.Context { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep.Context {
    public func list(
        isAnyIssueType: Bool? = nil,
        isGlobalContext: Bool? = nil,
        contextId: [Int64]? = nil,
        startAt: Int64? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldContextPage {
        try await self.contract.field.context.list(
            fieldId: self.fieldId,
            AtlassianJiraContracts1.Field.Context.Request.ListQuery(isAnyIssueType: isAnyIssueType, isGlobalContext: isGlobalContext, contextId: contextId, startAt: startAt, maxResults: maxResults)
        )
    }

    public func create(
        name: String,
        description: String? = nil,
        id: String? = nil,
        issueTypeIds: [String]? = nil,
        projectIds: [String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CreateCustomFieldContext {
        try await self.contract.field.context.create(
            fieldId: self.fieldId,
            AtlassianJiraContracts1.Field.Context.Request.Create(name: name, description: description, id: id, issueTypeIds: issueTypeIds, projectIds: projectIds)
        )
    }
}
