public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path {
    public struct Worklog: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var worklog: Atlassian.Jira.Path.Worklog { .init(contract: contract) }
}
