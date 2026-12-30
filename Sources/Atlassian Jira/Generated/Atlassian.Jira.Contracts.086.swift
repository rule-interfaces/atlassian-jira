public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_1
public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Reply

extension Atlassian.Jira.Path.FieldStep.OptionStep {
    public struct Issue: Sendable {
        package let contract: AtlassianJiraContracts.API
        package let fieldId: String
        package let optionId: Int64
    }
}

extension Atlassian.Jira.Path.FieldStep.OptionStep {
    public var issue: Atlassian.Jira.Path.FieldStep.OptionStep.Issue { .init(contract: contract, fieldId: fieldId, optionId: optionId) }
}

extension Atlassian.Jira.Path.FieldStep.OptionStep.Issue {
    public func delete(
        replaceWith: Int64? = nil,
        jql: String? = nil,
        overrideScreenSecurity: Bool? = nil,
        overrideEditableFlag: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfRemoveOptionFromIssuesResult? {
        try await self.contract.field.option.issue.delete(
            fieldId: self.fieldId,
            optionId: self.optionId,
            AtlassianJiraContracts1.Field.Option.Issue.Request.DeleteQuery(
                replaceWith: replaceWith,
                jql: jql,
                overrideScreenSecurity: overrideScreenSecurity,
                overrideEditableFlag: overrideEditableFlag
            )
        ).body
    }

    public func deleteReply(
        replaceWith: Int64? = nil,
        jql: String? = nil,
        overrideScreenSecurity: Bool? = nil,
        overrideEditableFlag: Bool? = nil
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfRemoveOptionFromIssuesResult?> {
        try await self.contract.field.option.issue.delete(
            fieldId: self.fieldId,
            optionId: self.optionId,
            AtlassianJiraContracts1.Field.Option.Issue.Request.DeleteQuery(
                replaceWith: replaceWith,
                jql: jql,
                overrideScreenSecurity: overrideScreenSecurity,
                overrideEditableFlag: overrideEditableFlag
            )
        )
    }
}
