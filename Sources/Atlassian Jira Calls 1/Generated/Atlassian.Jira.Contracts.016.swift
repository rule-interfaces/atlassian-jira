public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.App {
    public struct FieldStep: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldIdOrKey: String
    }
}

extension Atlassian.Jira.Path.App {
    public func field(_ fieldIdOrKey: String) -> Atlassian.Jira.Path.App.FieldStep { .init(contract: contract, fieldIdOrKey: fieldIdOrKey) }
}
