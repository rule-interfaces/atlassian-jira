public import Atlassian_Jira_Types

extension Atlassian.Jira.Path.Screens {
    public struct AddToDefault: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Screens {
    public var addToDefault: Atlassian.Jira.Path.Screens.AddToDefault { .init(contract: contract) }
}
