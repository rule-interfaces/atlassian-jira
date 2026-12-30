public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProjectTemplate: ProjectTemplate.Interface, Sendable {
        public protocol Interface {
            var editTemplate: AtlassianJiraContracts3.ProjectTemplate.EditTemplate { get }
            var liveTemplate: AtlassianJiraContracts3.ProjectTemplate.LiveTemplate { get }
            var removeTemplate: AtlassianJiraContracts3.ProjectTemplate.RemoveTemplate { get }
            var saveTemplate: AtlassianJiraContracts3.ProjectTemplate.SaveTemplate { get }
            func create(_ request: AtlassianJiraContracts3.ProjectTemplate.Request.Create) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension AtlassianJiraContracts3.ProjectTemplate: HTTP.Interface {}

extension AtlassianJiraContracts3.ProjectTemplate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/project-template"
        HTTP.Body.json(AtlassianJiraContracts3.ProjectTemplate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts3.ProjectTemplate {
    public enum Request {}
}

extension AtlassianJiraContracts3.ProjectTemplate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var details: Atlassian.Jira.CustomTemplatesProjectDetails?
        public var template: Atlassian.Jira.CustomTemplateRequest?

        @inline(never)
        public init(details: Atlassian.Jira.CustomTemplatesProjectDetails? = nil, template: Atlassian.Jira.CustomTemplateRequest? = nil) {
            self.details = details
            self.template = template
        }
    }
}
