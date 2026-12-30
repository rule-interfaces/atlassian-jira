public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.Rest.Internal.Api.Latest {
    public struct Worklog: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Rest.Internal.Api.Latest {
    public var worklog: Atlassian.Jira.Path.Rest.Internal.Api.Latest.Worklog { .init(contract: contract) }
}
