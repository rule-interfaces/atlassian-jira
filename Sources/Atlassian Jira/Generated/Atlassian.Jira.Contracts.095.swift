public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.FilterStep {
    public struct Owner: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path.FilterStep {
    public var owner: Atlassian.Jira.Path.FilterStep.Owner { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.FilterStep.Owner {
    public func update(accountId: String) async throws(Atlassian.Jira.Failure) {
        try await self.contract.filter.owner.update(id: self.id, AtlassianJiraContracts2.Filter.Owner.Request.Update(accountId: accountId))
    }
}
