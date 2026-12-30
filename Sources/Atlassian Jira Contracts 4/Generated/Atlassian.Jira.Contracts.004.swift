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
public import JSON_Macros

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var approximateCount: AtlassianJiraContracts4.Search.ApproximateCount { get }
            var jql: AtlassianJiraContracts4.Search.Jql { get }
            func callAsFunction(_ query: AtlassianJiraContracts4.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SearchResults
            func post(_ request: AtlassianJiraContracts4.Search.RequestValues.Post) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.SearchResults
        }
    }
}

extension AtlassianJiraContracts4.Search: HTTP.Interface {}

extension AtlassianJiraContracts4.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/search"
        HTTP.Query.form(AtlassianJiraContracts4.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts4.Search.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/search"
        HTTP.Body.json(AtlassianJiraContracts4.Search.RequestValues.Post.self)
    }
}

extension AtlassianJiraContracts4.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var jql: String?
        @Named("startAt")
        public var startAt: Int32?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("validateQuery")
        public var validateQuery: AtlassianJiraContracts4.Search.RequestValues.CallAsFunctionQuery.ValidateQuery?
        public var fields: [String]?
        public var expand: String?
        public var properties: [String]?
        @Named("fieldsByKeys")
        public var fieldsByKeys: Bool?
        @Named("failFast")
        public var failFast: Bool?

        public init(
            jql: String? = nil,
            startAt: Int32? = nil,
            maxResults: Int32? = nil,
            validateQuery: AtlassianJiraContracts4.Search.RequestValues.CallAsFunctionQuery.ValidateQuery? = nil,
            fields: [String]? = nil,
            expand: String? = nil,
            properties: [String]? = nil,
            fieldsByKeys: Bool? = nil,
            failFast: Bool? = nil
        ) {
            self.jql = jql
            self.startAt = startAt
            self.maxResults = maxResults
            self.validateQuery = validateQuery
            self.fields = fields
            self.expand = expand
            self.properties = properties
            self.fieldsByKeys = fieldsByKeys
            self.failFast = failFast
        }
    }
}

extension AtlassianJiraContracts4.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var expand: [String]?
        public var fields: [String]?
        @Named("fieldsByKeys")
        public var fieldsByKeys: Bool?
        public var jql: String?
        @Named("maxResults")
        public var maxResults: Int32?
        public var properties: [String]?
        @Named("startAt")
        public var startAt: Int32?
        @Named("validateQuery")
        public var validateQuery: AtlassianJiraContracts4.Search.RequestValues.Post.ValidateQuery?

        public init(
            expand: [String]? = nil,
            fields: [String]? = nil,
            fieldsByKeys: Bool? = nil,
            jql: String? = nil,
            maxResults: Int32? = nil,
            properties: [String]? = nil,
            startAt: Int32? = nil,
            validateQuery: AtlassianJiraContracts4.Search.RequestValues.Post.ValidateQuery? = nil
        ) {
            self.expand = expand
            self.fields = fields
            self.fieldsByKeys = fieldsByKeys
            self.jql = jql
            self.maxResults = maxResults
            self.properties = properties
            self.startAt = startAt
            self.validateQuery = validateQuery
        }
    }
}

extension AtlassianJiraContracts4.Search.RequestValues.CallAsFunctionQuery.ValidateQuery {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts4.Search.RequestValues.CallAsFunctionQuery {
    public enum ValidateQuery: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case strict
        case warn
        case none
        case `true`
        case `false`
    }
}

extension AtlassianJiraContracts4.Search.RequestValues.Post.ValidateQuery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "warn": .warn
            case "none": .none
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .warn: "warn"
        case .none: "none"
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts4.Search.RequestValues.Post {
    public enum ValidateQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case warn
        case none
        case `true`
        case `false`
        case other(String)
    }
}
