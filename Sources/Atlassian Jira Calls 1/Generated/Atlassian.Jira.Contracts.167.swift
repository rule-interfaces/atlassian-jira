import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Plans {
    public struct Plan: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Plans {
    public var plan: Atlassian.Jira.Path.Plans.Plan { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Plans.Plan {
    public func list(includeTrashed: Bool? = nil, includeArchived: Bool? = nil, cursor: String? = nil, maxResults: Int32? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PlanCursorPage {
        try await self.contract.plans.plan.list(
            AtlassianJiraContracts3.Plans.Plan.Request.ListQuery(includeTrashed: includeTrashed, includeArchived: includeArchived, cursor: cursor, maxResults: maxResults)
        )
    }

    public func create(
        issueSources: [Atlassian.Jira.CreateIssueSourceRequest],
        name: String,
        scheduling: Atlassian.Jira.CreateSchedulingRequest,
        useGroupId: Bool? = nil,
        crossProjectReleases: [Atlassian.Jira.CreateCrossProjectReleaseRequest]? = nil,
        customFields: [Atlassian.Jira.CreateCustomFieldRequest]? = nil,
        exclusionRules: Atlassian.Jira.CreateExclusionRulesRequest? = nil,
        leadAccountId: String? = nil,
        permissions: [Atlassian.Jira.CreatePermissionRequest]? = nil
    ) async throws(Atlassian.Jira.Failure) -> Int64 {
        try await self.contract.plans.plan.create(
            AtlassianJiraContracts3.Plans.Plan.Request.CreateQuery(useGroupId: useGroupId),
            AtlassianJiraContracts3.Plans.Plan.Request.Create(
                issueSources: issueSources,
                name: name,
                scheduling: scheduling,
                crossProjectReleases: crossProjectReleases,
                customFields: customFields,
                exclusionRules: exclusionRules,
                leadAccountId: leadAccountId,
                permissions: permissions
            )
        )
    }
}
