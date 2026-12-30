public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration {
    public struct Properties: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration {
    public var properties: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration.Properties { .init(contract: contract) }
}
