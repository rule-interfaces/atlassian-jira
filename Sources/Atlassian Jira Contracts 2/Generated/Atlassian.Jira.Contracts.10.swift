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
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func read(_ request: AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Status.Request.Read) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ForgePanelProjectPinStatusResponse
        }
    }
}

extension AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Status: HTTP.Interface {}

extension AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Status.Read: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/forge/panel/action/bulk/status"
        HTTP.Body.json(AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Status.Request.Read.self)
    }
}

extension AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Status {
    public enum Request {}
}

extension AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Read: Hashable, Sendable, JSON.Coded {
        @Named("moduleId")
        public var moduleId: String
        @Named("projectList")
        public var projectList: [String]

        public init(moduleId: String, projectList: [String]) {
            self.moduleId = moduleId
            self.projectList = projectList
        }
    }
}
