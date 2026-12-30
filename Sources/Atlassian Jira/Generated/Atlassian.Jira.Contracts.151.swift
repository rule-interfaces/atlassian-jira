public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.PriorityschemeStep {
    public struct Priorities: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: String
    }
}

extension Atlassian.Jira.Path.PriorityschemeStep {
    public var priorities: Atlassian.Jira.Path.PriorityschemeStep.Priorities { .init(contract: contract, schemeId: schemeId) }
}

extension Atlassian.Jira.Path.PriorityschemeStep.Priorities {
    public func list(startAt: String? = nil, maxResults: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PriorityWithSequencePage {
        try await self.contract.priorityscheme.priorities.list(schemeId: self.schemeId, AtlassianJiraContracts3.Priorityscheme.Priorities.Request.ListQuery(startAt: startAt, maxResults: maxResults))
    }
}
