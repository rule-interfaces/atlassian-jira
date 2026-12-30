import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Plans.PlanStep {
    public struct Archive: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let planId: Int64
    }
}

extension Atlassian.Jira.Path.Plans.PlanStep {
    public var archive: Atlassian.Jira.Path.Plans.PlanStep.Archive { .init(contract: contract, planId: planId) }
}

extension Atlassian.Jira.Path.Plans.PlanStep.Archive {
    public func callAsFunction() async throws(Atlassian.Jira.Failure) { try await self.contract.plans.plan.archive(planId: self.planId) }
}
