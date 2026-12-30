public import Atlassian_Jira_Calls_1
public import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration {
    public struct PropertiesStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let entityType: String
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration {
    public func properties(_ entityType: String) -> Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.PropertiesStep { .init(contract: contract, entityType: entityType) }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.PropertiesStep {
    public func update(
        _ headers: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties.Request.UpdateHeaders,
        _ request: [Atlassian.Jira.EntityPropertyDetails]
    ) async throws(Atlassian.Jira.Failure) {
        try await self.contract.rest.atlassianConnect.v1.migration.properties.update(entityType: self.entityType, headers, request)
    }
}
