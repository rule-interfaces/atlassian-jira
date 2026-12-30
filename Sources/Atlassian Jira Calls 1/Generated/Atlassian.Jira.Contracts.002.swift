public import Atlassian_Jira_Types

extension Atlassian.Jira {
    public struct Path: Sendable {
        package let contract: AtlassianJiraContracts.API

        public init(_ api: AtlassianJiraContracts.API) { contract = api }
    }
}

extension Atlassian.Jira.Path {
    public struct Agents: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path {
    public var agents: Atlassian.Jira.Path.Agents { .init(contract: contract) }
}
