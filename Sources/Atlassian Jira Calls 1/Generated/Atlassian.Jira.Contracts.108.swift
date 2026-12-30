import Atlassian_Jira_Contracts_2
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Issue {
    public struct Createmeta: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Issue {
    public var createmeta: Atlassian.Jira.Path.Issue.Createmeta { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Issue.Createmeta {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        projectIds: [String]? = nil,
        projectKeys: [String]? = nil,
        issuetypeIds: [String]? = nil,
        issuetypeNames: [String]? = nil,
        expand: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueCreateMetadata {
        try await self.contract.issue.createmeta.get(
            AtlassianJiraContracts2.Issue.Createmeta.Request.GetQuery(projectIds: projectIds, projectKeys: projectKeys, issuetypeIds: issuetypeIds, issuetypeNames: issuetypeNames, expand: expand)
        )
    }
}
