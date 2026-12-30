import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira.Path {
    public struct Resolution: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var resolution: Atlassian.Jira.Path.Resolution { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Resolution {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Resolution] { try await self.contract.resolution.list() }

    public func create(name: String, description: String? = nil, additional: [String: JSON] = [:]) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ResolutionId {
        try await self.contract.resolution.create(AtlassianJiraContracts3.Resolution.Request.Create(name: name, description: description, additional: additional))
    }
}
