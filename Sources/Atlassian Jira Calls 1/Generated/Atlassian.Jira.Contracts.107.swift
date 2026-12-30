import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issue {
    public struct Bulkfetch: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue {
    public var bulkfetch: Atlassian.Jira.Path.Issue.Bulkfetch { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue.Bulkfetch {
    public func callAsFunction(
        issueIdsOrKeys: [String],
        expand: [String]? = nil,
        fields: [String]? = nil,
        fieldsByKeys: Bool? = nil,
        properties: [String]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkIssueResults {
        try await self.contract.issue.bulkfetch(
            AtlassianJiraContracts2.Issue.Bulkfetch.RequestValues.CallAsFunction(issueIdsOrKeys: issueIdsOrKeys, expand: expand, fields: fields, fieldsByKeys: fieldsByKeys, properties: properties)
        )
    }
}
