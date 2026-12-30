public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Forge.Panel.Action.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Async: Async.Interface, Sendable {
        public protocol Interface {
            func submit(_ request: AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Async.Request.Submit) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ForgePanelProjectPinAsyncResponse
        }
    }
}

extension AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Async: HTTP.Interface {}

extension AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Async.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/forge/panel/action/bulk/async"
        HTTP.Body.json(AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Async.Request.Submit.self)
    }
}

extension AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Async {
    public enum Request {}
}

extension AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Async.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        @Named("moduleId")
        public var moduleId: String
        @Named("projectList")
        public var projectList: [Atlassian.Jira.ProjectPinAction]

        public init(moduleId: String, projectList: [Atlassian.Jira.ProjectPinAction]) {
            self.moduleId = moduleId
            self.projectList = projectList
        }
    }
}
