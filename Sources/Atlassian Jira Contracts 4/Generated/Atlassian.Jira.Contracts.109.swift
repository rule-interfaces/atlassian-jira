public import Atlassian_Jira_Types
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

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceRegistry: ServiceRegistry.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.ServiceRegistry.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ServiceRegistry]
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.ServiceRegistry: HTTP.Interface {}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.ServiceRegistry.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/atlassian-connect/1/service-registry"
        HTTP.Query.form(AtlassianJiraContracts4.Rest.AtlassianConnect.V1.ServiceRegistry.Request.ListQuery.self).minimum(1, "serviceIds") { $0.serviceIds.count }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.ServiceRegistry {
    public enum Request {}
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.ServiceRegistry.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("serviceIds")
        public var serviceIds: [String]

        public init(serviceIds: [String]) {
            self.serviceIds = serviceIds
        }
    }
}
