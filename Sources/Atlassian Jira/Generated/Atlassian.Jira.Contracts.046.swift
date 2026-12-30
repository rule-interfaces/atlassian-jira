public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path {
    public struct AvatarStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let type: String
    }
}

extension Atlassian.Jira.Path {
    public func avatar(_ type: String) -> Atlassian.Jira.Path.AvatarStep { .init(contract: contract, type: type) }
}
