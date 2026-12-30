public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path {
    public struct PriorityschemeStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let schemeId: String
    }
}

extension Atlassian.Jira.Path {
    public func priorityscheme(_ schemeId: String) -> Atlassian.Jira.Path.PriorityschemeStep { .init(contract: contract, schemeId: schemeId) }
}

extension Atlassian.Jira.Path.PriorityschemeStep {
    public func update(
        defaultPriorityId: Int64? = nil,
        description: String? = nil,
        mappings: Atlassian.Jira.PriorityMapping? = nil,
        name: String? = nil,
        priorities: Atlassian.Jira.UpdatePrioritiesInSchemeRequest? = nil,
        projects: Atlassian.Jira.UpdateProjectsInSchemeRequest? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UpdatePrioritySchemeResponse {
        try await self.contract.priorityscheme.update(
            schemeId: self.schemeId,
            AtlassianJiraContracts3.Priorityscheme.Request.Update(
                defaultPriorityId: defaultPriorityId,
                description: description,
                mappings: mappings,
                name: name,
                priorities: priorities,
                projects: projects
            )
        )
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.priorityscheme.delete(schemeId: self.schemeId) }
}
