public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.ComponentStep {
    public struct RelatedIssueCounts: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path.ComponentStep {
    public var relatedIssueCounts: Atlassian.Jira.Path.ComponentStep.RelatedIssueCounts { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.ComponentStep.RelatedIssueCounts {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ComponentIssuesCount { try await self.contract.component.relatedIssueCounts.get(id: self.id) }
}
