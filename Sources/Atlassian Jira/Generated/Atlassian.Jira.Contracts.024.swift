public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public struct ServiceRegistry: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public var serviceRegistry: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.ServiceRegistry { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.ServiceRegistry {
    public func list(serviceIds: [String]) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ServiceRegistry] {
        try await self.contract.rest.atlassianConnect.v1.serviceRegistry.list(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.ServiceRegistry.Request.ListQuery(serviceIds: serviceIds))
    }
}
