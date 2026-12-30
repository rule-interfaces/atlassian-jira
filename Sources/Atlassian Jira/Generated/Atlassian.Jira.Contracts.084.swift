public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.FieldStep.ContextStep.OptionStep {
    public struct Issue: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
        package let contextId: Int64
        package let optionId: Int64
    }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep.OptionStep {
    public var issue: Atlassian.Jira.Path.FieldStep.ContextStep.OptionStep.Issue { .init(contract: contract, fieldId: fieldId, contextId: contextId, optionId: optionId) }
}

extension Atlassian.Jira.Path.FieldStep.ContextStep.OptionStep.Issue {
    public func delete(replaceWith: Int64? = nil, jql: String? = nil) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfRemoveOptionFromIssuesResult? {
        try await self.contract.field.context.option.issue.delete(
            fieldId: self.fieldId,
            contextId: self.contextId,
            optionId: self.optionId,
            AtlassianJiraContracts1.Field.Context.Option.Issue.Request.DeleteQuery(replaceWith: replaceWith, jql: jql)
        ).body
    }

    public func deleteReply(
        replaceWith: Int64? = nil,
        jql: String? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfRemoveOptionFromIssuesResult?> {
        try await self.contract.field.context.option.issue.delete(
            fieldId: self.fieldId,
            contextId: self.contextId,
            optionId: self.optionId,
            AtlassianJiraContracts1.Field.Context.Option.Issue.Request.DeleteQuery(replaceWith: replaceWith, jql: jql)
        )
    }
}
