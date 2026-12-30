import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1

extension Atlassian.Jira.Path.Workflows {
    public struct DefaultEditor: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflows {
    public var defaultEditor: Atlassian.Jira.Path.Workflows.DefaultEditor { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflows.DefaultEditor {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.DefaultWorkflowEditorResponse { try await self.contract.workflows.defaultEditor.get() }
}
