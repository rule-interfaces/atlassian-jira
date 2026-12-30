public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issuesecurityschemes.Level {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func set(_ request: AtlassianJiraContracts2.Issuesecurityschemes.Level.Default.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Default: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Default.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuesecurityschemes/level/default"
        HTTP.Body.json(AtlassianJiraContracts2.Issuesecurityschemes.Level.Default.Request.Set.self)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Default {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Level.Default.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("defaultValues")
        public var defaultValues: [Atlassian.Jira.DefaultLevelValue]
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(defaultValues: [Atlassian.Jira.DefaultLevelValue], additional: [String: JSON] = [:]) {
            self.defaultValues = defaultValues
            self.additional = additional
        }
    }
}
