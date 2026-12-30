public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issuetypescreenscheme.Mapping {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func update(issueTypeScreenSchemeId: String, _ request: AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Default.Request.Update) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Default: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Default.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuetypescreenscheme"
        \.issueTypeScreenSchemeId
        "mapping/default"
        HTTP.Body.json(AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Default.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Default {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Mapping.Default.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("screenSchemeId")
        public var screenSchemeId: String

        public init(screenSchemeId: String) {
            self.screenSchemeId = screenSchemeId
        }
    }
}
