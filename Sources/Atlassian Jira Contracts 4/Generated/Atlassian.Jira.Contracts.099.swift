public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dynamic: Dynamic.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ConnectModules
            func create(_ request: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Request.Create) async throws(Atlassian.Jira.Failure)
            func delete(_ query: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic: HTTP.Interface {}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/atlassian-connect/1/app/module/dynamic"
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/atlassian-connect/1/app/module/dynamic"
        HTTP.Body.json(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Request.Create.self)
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/atlassian-connect/1/app/module/dynamic"
        HTTP.Query.form(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Request.DeleteQuery.self).minimum(1, "moduleKey") { $0.moduleKey?.count }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic {
    public enum Request {}
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var modules: [JSON]

        public init(modules: [JSON]) {
            self.modules = modules
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("moduleKey")
        public var moduleKey: [String]?

        public init(moduleKey: [String]? = nil) {
            self.moduleKey = moduleKey
        }
    }
}
