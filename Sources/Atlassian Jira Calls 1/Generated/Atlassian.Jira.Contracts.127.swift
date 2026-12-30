import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira.Path {
    public struct Issuesecurityschemes: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var issuesecurityschemes: Atlassian.Jira.Path.Issuesecurityschemes { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuesecurityschemes {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecuritySchemes { try await self.contract.issuesecurityschemes.list() }

    public func create(
        name: String,
        description: String? = nil,
        levels: [Atlassian.Jira.SecuritySchemeLevel]? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SecuritySchemeId {
        try await self.contract.issuesecurityschemes.create(AtlassianJiraContracts2.Issuesecurityschemes.Request.Create(name: name, description: description, levels: levels, additional: additional))
    }
}
