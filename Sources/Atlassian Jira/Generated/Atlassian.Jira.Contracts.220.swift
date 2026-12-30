public import Atlassian_Jira_Calls_1

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft {
    public struct Issuetype: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let workflowSchemeId: String
    }
}

extension Atlassian.Jira.Path.WorkflowschemeStep.Draft {
    public var issuetype: Atlassian.Jira.Path.WorkflowschemeStep.Draft.Issuetype { .init(contract: contract, workflowSchemeId: workflowSchemeId) }
}
