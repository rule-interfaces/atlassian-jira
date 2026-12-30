import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Plans.PlanStep {
    public struct Team: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let planId: Int64
    }
}

extension Atlassian.Jira.Path.Plans.PlanStep {
    public var team: Atlassian.Jira.Path.Plans.PlanStep.Team { .init(contract: contract, planId: planId) }
}

extension Atlassian.Jira.Path.Plans.PlanStep.Team {
    public func list(cursor: String? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TeamCursorPage {
        try await self.contract.plans.plan.team.list(planId: self.planId, AtlassianJiraContracts3.Plans.Plan.Team.Request.ListQuery(cursor: cursor, maxResults: maxResults))
    }
}
