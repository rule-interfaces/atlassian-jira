public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Workflowscheme.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Switch: Switch.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AtlassianJiraContracts4.Workflowscheme.Project.Switch.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?>
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Project.Switch: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Project.Switch.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflowscheme/project/switch"
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Project.Switch.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Atlassian.Jira.TaskProgressOfAny.Codec>>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Atlassian.Jira.TaskProgressOfAny.coder)), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Project.Switch {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflowscheme.Project.Switch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("mappingsByIssueTypeOverride")
        public var mappingsByIssueTypeOverride: [Atlassian.Jira.MappingsByIssueTypeOverride]?
        @Named("projectId")
        public var projectId: String?
        @Named("targetSchemeId")
        public var targetSchemeId: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(mappingsByIssueTypeOverride: [Atlassian.Jira.MappingsByIssueTypeOverride]? = nil, projectId: String? = nil, targetSchemeId: String? = nil, additional: [String: JSON] = [:]) {
            self.mappingsByIssueTypeOverride = mappingsByIssueTypeOverride
            self.projectId = projectId
            self.targetSchemeId = targetSchemeId
            self.additional = additional
        }
    }
}
