public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep.Context {
    public struct Issuetypemapping: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep.Context {
    public var issuetypemapping: Atlassian.Jira.Path.FieldStep.Context.Issuetypemapping { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep.Context.Issuetypemapping {
    public func list(contextId: [Int64]? = nil, startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeToContextMappingPage {
        try await self.contract.field.context.issuetypemapping.list(
            fieldId: self.fieldId,
            AtlassianJiraContracts1.Field.Context.Issuetypemapping.Request.ListQuery(contextId: contextId, startAt: startAt, maxResults: maxResults)
        )
    }
}
