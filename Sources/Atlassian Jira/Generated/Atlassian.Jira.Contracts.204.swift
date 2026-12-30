public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.VersionStep {
    public struct Mergeto: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let versionId: String
    }
}

extension Atlassian.Jira.Path.VersionStep {
    public var mergeto: Atlassian.Jira.Path.VersionStep.Mergeto { .init(contract: contract, versionId: versionId) }
}
