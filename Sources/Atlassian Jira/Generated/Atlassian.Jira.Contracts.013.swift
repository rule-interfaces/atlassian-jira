public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public struct Addons: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public var addons: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Addons { .init(contract: contract) }
}
