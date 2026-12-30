public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FieldStep.Option.Suggestions {
    public struct Search: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
    }
}

extension Atlassian.Jira.Path.FieldStep.Option.Suggestions {
    public var search: Atlassian.Jira.Path.FieldStep.Option.Suggestions.Search { .init(contract: contract, fieldId: fieldId) }
}

extension Atlassian.Jira.Path.FieldStep.Option.Suggestions.Search {
    public func callAsFunction(startAt: Int64? = nil, maxResults: Int32? = nil, projectId: Int64? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueFieldOptionPage {
        try await self.contract.field.option.suggestions.search(
            fieldId: self.fieldId,
            AtlassianJiraContracts1.Field.Option.Suggestions.Search.RequestValues.CallAsFunctionQuery(startAt: startAt, maxResults: maxResults, projectId: projectId)
        )
    }
}
