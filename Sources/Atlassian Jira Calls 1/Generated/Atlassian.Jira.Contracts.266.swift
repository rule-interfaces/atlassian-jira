public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.User {
    public struct Viewissue: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.User {
    public var viewissue: Atlassian.Jira.Path.User.Viewissue { .init(contract: contract) }
}
