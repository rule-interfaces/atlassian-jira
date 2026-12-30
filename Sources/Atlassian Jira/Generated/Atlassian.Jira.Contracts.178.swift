public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct ProjectCategoryStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: Int64
    }
}

extension Atlassian.Jira.Path {
    public func projectCategory(_ id: Int64) -> Atlassian.Jira.Path.ProjectCategoryStep { .init(contract: contract, id: id) }
}

extension Atlassian.Jira.Path.ProjectCategoryStep {
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectCategory { try await self.contract.projectCategory.get(id: self.id) }

    public func update(
        description: String? = nil,
        id: String? = nil,
        name: String? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UpdatedProjectCategory {
        try await self.contract.projectCategory.update(id: self.id, AtlassianJiraContracts3.ProjectCategory.Request.Update(description: description, id: id, name: name, self: _self))
    }

    public func delete() async throws(Atlassian.Jira.Failure) { try await self.contract.projectCategory.delete(id: self.id) }
}
