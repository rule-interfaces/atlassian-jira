import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Priorityscheme {
    public struct Mappings: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Priorityscheme {
    public var mappings: Atlassian.Jira.Path.Priorityscheme.Mappings { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Priorityscheme.Mappings {
    public func callAsFunction(
        maxResults: Int32? = nil,
        priorities: Atlassian.Jira.SuggestedMappingsForPrioritiesRequest? = nil,
        projects: Atlassian.Jira.SuggestedMappingsForProjectsRequest? = nil,
        schemeId: Int64? = nil,
        startAt: Int64? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PriorityWithSequencePage {
        try await self.contract.priorityscheme.mappings(
            AtlassianJiraContracts3.Priorityscheme.Mappings.RequestValues.CallAsFunction(maxResults: maxResults, priorities: priorities, projects: projects, schemeId: schemeId, startAt: startAt)
        )
    }
}
