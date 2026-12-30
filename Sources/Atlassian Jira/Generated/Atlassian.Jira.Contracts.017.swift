public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public struct Migration: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.AtlassianConnect.V1 {
    public var migration: Atlassian.Jira.Path.Rest.AtlassianConnect.V1.Migration { .init(contract: contract) }
}
