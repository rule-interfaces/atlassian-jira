public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts3.Screens.Tabs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func list(screenId: Int64, tabId: Int64, _ query: AtlassianJiraContracts3.Screens.Tabs.Fields.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ScreenableField]
            func add(
                screenId: Int64,
                tabId: Int64,
                _ query: AtlassianJiraContracts3.Screens.Tabs.Fields.Request.AddQuery,
                _ request: AtlassianJiraContracts3.Screens.Tabs.Fields.Request.Add
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ScreenableField
            func delete(screenId: Int64, tabId: Int64, id: String) async throws(Atlassian.Jira.Failure)
            func move(screenId: Int64, tabId: Int64, id: String, _ request: AtlassianJiraContracts3.Screens.Tabs.Fields.Request.Move) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Fields: HTTP.Interface {}

extension AtlassianJiraContracts3.Screens.Tabs.Fields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/screens"
        \.screenId
        "tabs"
        \.tabId
        "fields"
        HTTP.Query.form(AtlassianJiraContracts3.Screens.Tabs.Fields.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Fields.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/screens"
        \.screenId
        "tabs"
        \.tabId
        "fields"
        HTTP.Query.form(AtlassianJiraContracts3.Screens.Tabs.Fields.Request.AddQuery.self)
        HTTP.Body.json(AtlassianJiraContracts3.Screens.Tabs.Fields.Request.Add.self)
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Fields.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/screens"
        \.screenId
        "tabs"
        \.tabId
        "fields"
        \.id
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Fields.Move: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/screens"
        \.screenId
        "tabs"
        \.tabId
        "fields"
        \.id
        "move"
        HTTP.Body.json(AtlassianJiraContracts3.Screens.Tabs.Fields.Request.Move.self)
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Fields {
    public enum Request {}
}

extension AtlassianJiraContracts3.Screens.Tabs.Fields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectKey")
        public var projectKey: String?

        public init(projectKey: String? = nil) {
            self.projectKey = projectKey
        }
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Fields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddQuery: Hashable, Sendable, Form.Coded {
        @Named("skipFieldAssociation")
        public var skipFieldAssociation: Bool?

        public init(skipFieldAssociation: Bool? = nil) {
            self.skipFieldAssociation = skipFieldAssociation
        }
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String

        public init(fieldId: String) {
            self.fieldId = fieldId
        }
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        public var after: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var position: AtlassianJiraContracts3.Screens.Tabs.Fields.Request.Move.Position?

        public init(after: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, position: AtlassianJiraContracts3.Screens.Tabs.Fields.Request.Move.Position? = nil) {
            self.after = after
            self.position = position
        }
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Fields.Request.Move.Position {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Earlier": .earlier
            case "Later": .later
            case "First": .first
            case "Last": .last
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .earlier: "Earlier"
        case .later: "Later"
        case .first: "First"
        case .last: "Last"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts3.Screens.Tabs.Fields.Request.Move {
    public enum Position: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case earlier
        case later
        case first
        case last
        case other(String)
    }
}
