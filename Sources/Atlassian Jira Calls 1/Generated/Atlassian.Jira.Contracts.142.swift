import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Jql {
    public struct Autocompletedata: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Jql {
    public var autocompletedata: Atlassian.Jira.Path.Jql.Autocompletedata { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Jql.Autocompletedata {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JQLReferenceData { try await self.contract.jql.autocompletedata.get() }

    public func post(includeCollapsedFields: Bool? = nil, projectIds: [Int64]? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.JQLReferenceData {
        try await self.contract.jql.autocompletedata.post(AtlassianJiraContracts2.Jql.Autocompletedata.Request.Post(includeCollapsedFields: includeCollapsedFields, projectIds: projectIds))
    }
}
