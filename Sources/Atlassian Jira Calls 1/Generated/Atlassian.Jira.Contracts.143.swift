import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Jql.Autocompletedata {
    public struct Suggestions: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Jql.Autocompletedata {
    public var suggestions: Atlassian.Jira.Path.Jql.Autocompletedata.Suggestions { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Jql.Autocompletedata.Suggestions {
    public func get(
        fieldName: String? = nil,
        fieldValue: String? = nil,
        predicateName: String? = nil,
        predicateValue: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AutoCompleteSuggestions {
        try await self.contract.jql.autocompletedata.suggestions.get(
            AtlassianJiraContracts2.Jql.Autocompletedata.Suggestions.Request.GetQuery(
                fieldName: fieldName,
                fieldValue: fieldValue,
                predicateName: predicateName,
                predicateValue: predicateValue,
                maxResults: maxResults
            )
        )
    }
}
