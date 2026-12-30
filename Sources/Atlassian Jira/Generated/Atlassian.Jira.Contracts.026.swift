public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.AddonsStep {
    public struct Properties: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let addonKey: String
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.AddonsStep {
    public var properties: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.AddonsStep.Properties { .init(contract: contract, addonKey: addonKey) }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.AddonsStep.Properties {
    public func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys { try await self.contract.rest.atlassianConnect.v1.addons.properties.list(addonKey: self.addonKey) }
}
