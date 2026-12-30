public import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Plans.PlanStep.Team {
    public struct AtlassianStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let planId: Int64
    }
}

extension Atlassian.Jira.Path.Plans.PlanStep.Team {
    public var atlassian: Atlassian.Jira.Path.Plans.PlanStep.Team.AtlassianStep { .init(contract: contract, planId: planId) }
}

extension Atlassian.Jira.Path.Plans.PlanStep.Team.AtlassianStep {
    public func add(
        id: String,
        planningStyle: AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Request.Add.PlanningStyle,
        capacity: Double? = nil,
        issueSourceId: Int64? = nil,
        sprintLength: Int64? = nil
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.plans.plan.team.atlassianValue.add(
            planId: self.planId,
            AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue.Request.Add(id: id, planningStyle: planningStyle, capacity: capacity, issueSourceId: issueSourceId, sprintLength: sprintLength)
        )
    }
}
