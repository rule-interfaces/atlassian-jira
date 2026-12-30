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
import JSON

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Createmeta: Createmeta.Interface, Sendable {
        public protocol Interface {
            var issuetypes: AtlassianJiraContracts2.Issue.Createmeta.Issuetypes { get }
            func get(_ query: AtlassianJiraContracts2.Issue.Createmeta.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueCreateMetadata
        }
    }
}

extension AtlassianJiraContracts2.Issue.Createmeta: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Createmeta.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue/createmeta"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Createmeta.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Createmeta {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Createmeta.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectIds")
        public var projectIds: [String]?
        @Named("projectKeys")
        public var projectKeys: [String]?
        @Named("issuetypeIds")
        public var issuetypeIds: [String]?
        @Named("issuetypeNames")
        public var issuetypeNames: [String]?
        public var expand: String?

        public init(projectIds: [String]? = nil, projectKeys: [String]? = nil, issuetypeIds: [String]? = nil, issuetypeNames: [String]? = nil, expand: String? = nil) {
            self.projectIds = projectIds
            self.projectKeys = projectKeys
            self.issuetypeIds = issuetypeIds
            self.issuetypeNames = issuetypeNames
            self.expand = expand
        }
    }
}
