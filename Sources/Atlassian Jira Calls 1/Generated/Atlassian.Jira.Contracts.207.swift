import Atlassian_Jira_Contracts_3
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Projectvalidate {
    public struct ValidProjectName: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Projectvalidate {
    public var validProjectName: Atlassian.Jira.Path.Projectvalidate.ValidProjectName { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Projectvalidate.ValidProjectName {
    public func get(name: String) async throws(Atlassian.Jira.Failure) -> String {
        try await self.contract.projectvalidate.validProjectName.get(AtlassianJiraContracts3.Projectvalidate.ValidProjectName.Request.GetQuery(name: name))
    }
}
