public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.Internal.Api {
    public struct Latest: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.Internal.Api {
    public var latest: Atlassian.Jira.Path.Rest.Internal.Api.Latest { .init(contract: contract) }
}
