public import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path {
    public struct Issuetype: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var issuetype: Atlassian.Jira.Path.Issuetype { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issuetype {
    public func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.IssueTypeDetails] { try await self.contract.issuetype.list() }

    public func create(
        name: String,
        description: String? = nil,
        hierarchyLevel: Int32? = nil,
        type: AtlassianJiraContracts2.Issuetype.Request.Create.TypeValue? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeDetails {
        try await self.contract.issuetype.create(AtlassianJiraContracts2.Issuetype.Request.Create(name: name, description: description, hierarchyLevel: hierarchyLevel, type: type))
    }
}
