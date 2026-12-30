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

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplicationProperties: ApplicationProperties.Interface, Sendable {
        public protocol Interface {
            var advancedSettings: AtlassianJiraContracts1.ApplicationProperties.AdvancedSettings { get }
            func list(_ query: AtlassianJiraContracts1.ApplicationProperties.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ApplicationProperty]
            func set(id: String, _ request: AtlassianJiraContracts1.ApplicationProperties.Request.Set) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ApplicationProperty
        }
    }
}

extension AtlassianJiraContracts1.ApplicationProperties: HTTP.Interface {}

extension AtlassianJiraContracts1.ApplicationProperties.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/application-properties"
        HTTP.Query.form(AtlassianJiraContracts1.ApplicationProperties.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.ApplicationProperties.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/application-properties"
        \.id
        HTTP.Body.json(AtlassianJiraContracts1.ApplicationProperties.Request.Set.self)
    }
}

extension AtlassianJiraContracts1.ApplicationProperties {
    public enum Request {}
}

extension AtlassianJiraContracts1.ApplicationProperties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var key: String?
        @Named("permissionLevel")
        public var permissionLevel: String?
        @Named("keyFilter")
        public var keyFilter: String?

        public init(key: String? = nil, permissionLevel: String? = nil, keyFilter: String? = nil) {
            self.key = key
            self.permissionLevel = permissionLevel
            self.keyFilter = keyFilter
        }
    }
}

extension AtlassianJiraContracts1.ApplicationProperties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: String?

        public init(id: String? = nil, value: String? = nil) {
            self.id = id
            self.value = value
        }
    }
}
