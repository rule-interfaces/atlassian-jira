public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuetype: Issuetype.Interface, Sendable {
        public protocol Interface {
            var project: AtlassianJiraContracts2.Issuetype.Project { get }
            var properties: AtlassianJiraContracts2.Issuetype.Properties { get }
            var alternatives: AtlassianJiraContracts2.Issuetype.Alternatives { get }
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.IssueTypeDetails]
            func create(_ request: AtlassianJiraContracts2.Issuetype.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeDetails
            func get(issueTypeId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeDetails
            func update(issueTypeId: String, _ request: AtlassianJiraContracts2.Issuetype.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeDetails
            func delete(issueTypeId: String, _ query: AtlassianJiraContracts2.Issuetype.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
            func loadAvatar(
                issueTypeId: String,
                _ query: AtlassianJiraContracts2.Issuetype.Request.LoadAvatarQuery,
                _ request: HTTP.Body.Media
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Avatar
        }
    }
}

extension AtlassianJiraContracts2.Issuetype: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetype.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuetype"
    }
}

extension AtlassianJiraContracts2.Issuetype.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issuetype"
        HTTP.Body.json(AtlassianJiraContracts2.Issuetype.Request.Create.self)
    }
}

extension AtlassianJiraContracts2.Issuetype.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/issuetype/project")
        "rest/api/3/issuetype"
        \.issueTypeId
    }
}

extension AtlassianJiraContracts2.Issuetype.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuetype"
        \.issueTypeId
        HTTP.Body.json(AtlassianJiraContracts2.Issuetype.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Issuetype.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issuetype"
        \.issueTypeId
        HTTP.Query.form(AtlassianJiraContracts2.Issuetype.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuetype.LoadAvatar: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/issuetype"
        \.issueTypeId
        "avatar2"
        HTTP.Query.form(AtlassianJiraContracts2.Issuetype.Request.LoadAvatarQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension AtlassianJiraContracts2.Issuetype {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuetype.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        @Named("hierarchyLevel")
        public var hierarchyLevel: Int32?
        public var type: AtlassianJiraContracts2.Issuetype.Request.Create.TypeValue?

        public init(name: String, description: String? = nil, hierarchyLevel: Int32? = nil, type: AtlassianJiraContracts2.Issuetype.Request.Create.TypeValue? = nil) {
            self.name = name
            self.description = description
            self.hierarchyLevel = hierarchyLevel
            self.type = type
        }
    }
}

extension AtlassianJiraContracts2.Issuetype.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("avatarId")
        public var avatarId: Int64?
        public var description: String?
        public var name: String?

        public init(avatarId: Int64? = nil, description: String? = nil, name: String? = nil) {
            self.avatarId = avatarId
            self.description = description
            self.name = name
        }
    }
}

extension AtlassianJiraContracts2.Issuetype.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("alternativeIssueTypeId")
        public var alternativeIssueTypeId: String?

        public init(alternativeIssueTypeId: String? = nil) {
            self.alternativeIssueTypeId = alternativeIssueTypeId
        }
    }
}

extension AtlassianJiraContracts2.Issuetype.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct LoadAvatarQuery: Hashable, Sendable, Form.Coded {
        public var size: Int32
        public var x: Int32?
        public var y: Int32?

        public init(size: Int32, x: Int32? = nil, y: Int32? = nil) {
            self.size = size
            self.x = x
            self.y = y
        }
    }
}

extension AtlassianJiraContracts2.Issuetype.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subtask": .subtask
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subtask: "subtask"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts2.Issuetype.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subtask
        case standard
        case other(String)
    }
}
