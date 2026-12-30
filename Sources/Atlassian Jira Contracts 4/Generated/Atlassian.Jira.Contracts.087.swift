public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Workflowscheme.Draft {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publish: Publish.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                workflowSchemeId: String,
                _ query: AtlassianJiraContracts4.Workflowscheme.Draft.Publish.RequestValues.CallAsFunctionQuery,
                _ request: AtlassianJiraContracts4.Workflowscheme.Draft.Publish.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?>
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Publish: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Publish.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/workflowscheme"
        \.workflowSchemeId
        "draft/publish"
        HTTP.Query.form(AtlassianJiraContracts4.Workflowscheme.Draft.Publish.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AtlassianJiraContracts4.Workflowscheme.Draft.Publish.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Atlassian.Jira.TaskProgressOfAny.Codec>>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Atlassian.Jira.TaskProgressOfAny.coder)), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Publish {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Publish.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("validateOnly")
        public var validateOnly: Bool?

        public init(validateOnly: Bool? = nil) {
            self.validateOnly = validateOnly
        }
    }
}

extension AtlassianJiraContracts4.Workflowscheme.Draft.Publish.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("statusMappings")
        public var statusMappings: [Atlassian.Jira.StatusMapping]?

        public init(statusMappings: [Atlassian.Jira.StatusMapping]? = nil) {
            self.statusMappings = statusMappings
        }
    }
}
