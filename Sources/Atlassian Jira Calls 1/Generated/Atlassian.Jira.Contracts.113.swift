import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issue {
    public struct Picker: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue {
    public var picker: Atlassian.Jira.Path.Issue.Picker { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue.Picker {
    public func callAsFunction(
        query: String? = nil,
        currentJql: String? = nil,
        currentIssueKey: String? = nil,
        currentProjectId: String? = nil,
        showSubTasks: Bool? = nil,
        showSubTaskParent: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssuePickerSuggestions {
        try await self.contract.issue.picker(
            AtlassianJiraContracts2.Issue.Picker.RequestValues.CallAsFunctionQuery(
                query: query,
                currentJql: currentJql,
                currentIssueKey: currentIssueKey,
                currentProjectId: currentProjectId,
                showSubTasks: showSubTasks,
                showSubTaskParent: showSubTaskParent
            )
        )
    }
}
