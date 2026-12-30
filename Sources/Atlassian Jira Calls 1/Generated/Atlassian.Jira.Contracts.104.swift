import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira.Path {
    public struct Issue: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var issue: Atlassian.Jira.Path.Issue { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue {
    public func create(
        updateHistory: Bool? = nil,
        preferFieldAssociatedErrors: Bool? = nil,
        notifyUsers: Bool? = nil,
        fields: JSON? = nil,
        historyMetadata: Atlassian.Jira.HistoryMetadata? = nil,
        properties: [Atlassian.Jira.EntityProperty]? = nil,
        transition: Atlassian.Jira.IssueTransition? = nil,
        update: [String: [Atlassian.Jira.FieldUpdateOperation]]? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CreatedIssue {
        try await self.contract.issue.create(
            AtlassianJiraContracts2.Issue.Request.CreateQuery(updateHistory: updateHistory, preferFieldAssociatedErrors: preferFieldAssociatedErrors, notifyUsers: notifyUsers),
            AtlassianJiraContracts2.Issue.Request.Create(fields: fields, historyMetadata: historyMetadata, properties: properties, transition: transition, update: update, additional: additional)
        )
    }
}
