public import Atlassian_Jira_Calls_1
import Atlassian_Jira_Contracts_4
public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Atlassian.Jira.Path.Workflowscheme.Project {
    public struct Switch: Sendable {
        package let contract: AtlassianJiraContracts.API
    }
}

extension Atlassian.Jira.Path.Workflowscheme.Project {
    public var `switch`: Atlassian.Jira.Path.Workflowscheme.Project.Switch { .init(contract: contract) }
}

extension Atlassian.Jira.Path.Workflowscheme.Project.Switch {
    public func callAsFunction(
        mappingsByIssueTypeOverride: [Atlassian.Jira.MappingsByIssueTypeOverride]? = nil,
        projectId: String? = nil,
        targetSchemeId: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TaskProgressOfAny? {
        try await self.contract.workflowscheme.project.`switch`(
            AtlassianJiraContracts4.Workflowscheme.Project.Switch.RequestValues.CallAsFunction(
                mappingsByIssueTypeOverride: mappingsByIssueTypeOverride,
                projectId: projectId,
                targetSchemeId: targetSchemeId,
                additional: additional
            )
        ).body
    }

    public func reply(
        mappingsByIssueTypeOverride: [Atlassian.Jira.MappingsByIssueTypeOverride]? = nil,
        projectId: String? = nil,
        targetSchemeId: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?> {
        try await self.contract.workflowscheme.project.`switch`(
            AtlassianJiraContracts4.Workflowscheme.Project.Switch.RequestValues.CallAsFunction(
                mappingsByIssueTypeOverride: mappingsByIssueTypeOverride,
                projectId: projectId,
                targetSchemeId: targetSchemeId,
                additional: additional
            )
        )
    }
}
