public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Workflowscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            var mappings: AtlassianJiraContracts4.Workflowscheme.Update.Mappings { get }
            func callAsFunction(
                _ request: AtlassianJiraContracts4.Workflowscheme.Update.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, AtlassianJiraContracts4.Workflowscheme.Update.Reply.CallAsFunctionReply>
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Update: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Update.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflowscheme/update"
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Update.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<AtlassianJiraContracts4.Workflowscheme.Update.Reply.CallAsFunctionReply>>, Atlassian.Jira.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), AtlassianJiraContracts4.Workflowscheme.Update.Reply.CallAsFunctionReply.coder, redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Update {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflowscheme.Update.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var name: String
        public var version: Atlassian.Jira.DocumentVersion
        @Named("defaultWorkflowId")
        public var defaultWorkflowId: String?
        @Named("statusMappingsByIssueTypeOverride")
        public var statusMappingsByIssueTypeOverride: [Atlassian.Jira.MappingsByIssueTypeOverride]?
        @Named("statusMappingsByWorkflows")
        public var statusMappingsByWorkflows: [Atlassian.Jira.MappingsByWorkflow]?
        @Named("workflowsForIssueTypes")
        public var workflowsForIssueTypes: [Atlassian.Jira.WorkflowSchemeAssociation]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            description: String,
            id: String,
            name: String,
            version: Atlassian.Jira.DocumentVersion,
            defaultWorkflowId: String? = nil,
            statusMappingsByIssueTypeOverride: [Atlassian.Jira.MappingsByIssueTypeOverride]? = nil,
            statusMappingsByWorkflows: [Atlassian.Jira.MappingsByWorkflow]? = nil,
            workflowsForIssueTypes: [Atlassian.Jira.WorkflowSchemeAssociation]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.description = description
            self.id = id
            self.name = name
            self.version = version
            self.defaultWorkflowId = defaultWorkflowId
            self.statusMappingsByIssueTypeOverride = statusMappingsByIssueTypeOverride
            self.statusMappingsByWorkflows = statusMappingsByWorkflows
            self.workflowsForIssueTypes = workflowsForIssueTypes
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Update {
    public enum Reply {}
}

extension AtlassianJiraContracts4.Workflowscheme.Update.Reply {
    public enum CallAsFunctionReply: Hashable, Sendable {
        case ok
        case status303(Atlassian.Jira.TaskProgressOfAny)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Update.Reply.CallAsFunctionReply {
    static var coder: HTTP.Reply.Cases<AtlassianJiraContracts4.Workflowscheme.Update.Reply.CallAsFunctionReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok
                case 303: .status303(try HTTP.Reply.JSON(Atlassian.Jira.TaskProgressOfAny.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: AtlassianJiraContracts4.Workflowscheme.Update.Reply.CallAsFunctionReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok, 200): break
                case (.status303(let value), 303): try HTTP.Reply.JSON(Atlassian.Jira.TaskProgressOfAny.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
