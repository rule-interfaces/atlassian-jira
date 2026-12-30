public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.UniversalAvatar {
    public struct View: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.UniversalAvatar {
    public var view: Atlassian.Jira.Path.UniversalAvatar.View { .init(contract: contract) }
}
