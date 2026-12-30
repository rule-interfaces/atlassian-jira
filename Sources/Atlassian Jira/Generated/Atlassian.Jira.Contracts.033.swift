public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Rest.Forge.V1.App {
    public struct Properties: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.Forge.V1.App {
    public var properties: Atlassian.Jira.Path.Rest.Forge.V1.App.Properties { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Rest.Forge.V1.App.Properties {
    public func list() async throws(Atlassian.Jira.Failure) -> AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Reply.List { try await self.contract.rest.forge.v1.app.properties.list() }
}
