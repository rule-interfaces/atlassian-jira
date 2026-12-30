public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public struct AddonsStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let addonKey: String
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public func addons(_ addonKey: String) -> Atlassian.Jira.Path.Rest.AtlassianConnect.V1.AddonsStep { .init(contract: contract, addonKey: addonKey) }
}
