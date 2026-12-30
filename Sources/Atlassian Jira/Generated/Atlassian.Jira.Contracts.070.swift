public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep {
    public struct Contexts: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep {
    public var contexts: Atlassian.Jira.Path.FieldStep.Contexts { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep.Contexts {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(startAt: Int64? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ContextPage {
        try await self.contract.field.contexts.list(fieldId: self.fieldId, AtlassianJiraContracts1.Field.Contexts.Request.ListQuery(startAt: startAt, maxResults: maxResults))
    }
}
