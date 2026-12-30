import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Plans.PlanStep {
    public struct Trash: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let planId: Int64
    }
}

extension Atlassian.Jira.Path.Plans.PlanStep {
    public var trash: Atlassian.Jira.Path.Plans.PlanStep.Trash { .init(contract: contract, planId: planId) }
}

extension Atlassian.Jira.Path.Plans.PlanStep.Trash {
    public func callAsFunction() async throws(Atlassian.Jira.Failure) { try await self.contract.plans.plan.trash(planId: self.planId) }
}
