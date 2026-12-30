public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.AttachmentStep {
    public struct Expand: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let id: String
    }
}

extension Atlassian.Jira.Path.AttachmentStep {
    public var expand: Atlassian.Jira.Path.AttachmentStep.Expand { .init(contract: contract, id: id) }
}
