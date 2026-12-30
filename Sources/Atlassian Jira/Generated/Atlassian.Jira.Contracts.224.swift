public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.WorkflowschemeStep {
    public struct Issuetype: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowSchemeId: String
    }
}

extension Atlassian.Jira.Path.WorkflowschemeStep {
    public var issuetype: Atlassian.Jira.Path.WorkflowschemeStep.Issuetype { .init(contract: contract, workflowSchemeId: workflowSchemeId) }
}
