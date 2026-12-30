public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.FieldStep.Context {
    public struct Projectmapping: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep.Context {
    public var projectmapping: Atlassian.Jira.Path.FieldStep.Context.Projectmapping { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep.Context.Projectmapping {
    public func list(contextId: [Int64]? = nil, startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldContextProjectMappingPage {
        try await self.contract.field.context.projectmapping.list(
            fieldId: self.fieldId,
            AtlassianJiraContracts1.Field.Context.Projectmapping.Request.ListQuery(contextId: contextId, startAt: startAt, maxResults: maxResults)
        )
    }
}
