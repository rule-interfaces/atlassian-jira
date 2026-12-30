import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
public import IETF_RFC_3986

extension Atlassian.Jira.Path {
    public struct ProjectCategory: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var projectCategory: Atlassian.Jira.Path.ProjectCategory { .init(contract: contract) }
}

extension Atlassian.Jira.Path.ProjectCategory {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ProjectCategory] { try await self.contract.projectCategory.list() }

    public func create(
        description: String? = nil,
        id: String? = nil,
        name: String? = nil,
        self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectCategory {
        try await self.contract.projectCategory.create(AtlassianJiraContracts3.ProjectCategory.Request.Create(description: description, id: id, name: name, self: _self))
    }
}
