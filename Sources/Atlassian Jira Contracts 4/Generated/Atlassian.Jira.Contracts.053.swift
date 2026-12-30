public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Version: Version.Interface, Sendable {
        public protocol Interface {
            var relatedwork: AtlassianJiraContracts4.Version.Relatedwork { get }
            var mergeto: AtlassianJiraContracts4.Version.Mergeto { get }
            var relatedIssueCounts: AtlassianJiraContracts4.Version.RelatedIssueCounts { get }
            var unresolvedIssueCount: AtlassianJiraContracts4.Version.UnresolvedIssueCount { get }
            func create(_ request: AtlassianJiraContracts4.Version.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Version
            func get(versionId: String, _ query: AtlassianJiraContracts4.Version.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Version
            func update(versionId: String, _ request: AtlassianJiraContracts4.Version.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Version
            func delete(versionId: String, _ query: AtlassianJiraContracts4.Version.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
            func move(versionId: String, _ request: AtlassianJiraContracts4.Version.Request.Move) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Version
            func removeAndSwap(versionId: String, _ request: AtlassianJiraContracts4.Version.Request.RemoveAndSwap) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Version: HTTP.Interface {}

extension AtlassianJiraContracts4.Version.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/version"
        HTTP.Body.json(AtlassianJiraContracts4.Version.Request.Create.self)
    }
}

extension AtlassianJiraContracts4.Version.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/version"
        \.versionId
        HTTP.Query.form(AtlassianJiraContracts4.Version.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts4.Version.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/version"
        \.versionId
        HTTP.Body.json(AtlassianJiraContracts4.Version.Request.Update.self)
    }
}

extension AtlassianJiraContracts4.Version.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/version"
        \.versionId
        HTTP.Query.form(AtlassianJiraContracts4.Version.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts4.Version.Move: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/version"
        \.versionId
        "move"
        HTTP.Body.json(AtlassianJiraContracts4.Version.Request.Move.self)
    }
}

extension AtlassianJiraContracts4.Version.RemoveAndSwap: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/version"
        \.versionId
        "removeAndSwap"
        HTTP.Body.json(AtlassianJiraContracts4.Version.Request.RemoveAndSwap.self)
    }
}

extension AtlassianJiraContracts4.Version {
    public enum Request {}
}

extension AtlassianJiraContracts4.Version.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var approvers: [Atlassian.Jira.VersionApprover]?
        public var archived: Bool?
        public var description: String?
        public var driver: String?
        public var expand: String?
        public var id: String?
        @Named("issuesStatusForFixVersion")
        public var issuesStatusForFixVersion: Atlassian.Jira.VersionIssuesStatus?
        @Named("moveUnfixedIssuesTo")
        public var moveUnfixedIssuesTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var name: String?
        public var operations: [Atlassian.Jira.SimpleLink]?
        public var overdue: Bool?
        public var project: String?
        @Named("projectId")
        public var projectId: Int64?
        @Named("releaseDate")
        public var releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var released: Bool?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("userReleaseDate")
        public var userReleaseDate: String?
        @Named("userStartDate")
        public var userStartDate: String?

        public init(
            approvers: [Atlassian.Jira.VersionApprover]? = nil,
            archived: Bool? = nil,
            description: String? = nil,
            driver: String? = nil,
            expand: String? = nil,
            id: String? = nil,
            issuesStatusForFixVersion: Atlassian.Jira.VersionIssuesStatus? = nil,
            moveUnfixedIssuesTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            name: String? = nil,
            operations: [Atlassian.Jira.SimpleLink]? = nil,
            overdue: Bool? = nil,
            project: String? = nil,
            projectId: Int64? = nil,
            releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            released: Bool? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            userReleaseDate: String? = nil,
            userStartDate: String? = nil
        ) {
            self.approvers = approvers
            self.archived = archived
            self.description = description
            self.driver = driver
            self.expand = expand
            self.id = id
            self.issuesStatusForFixVersion = issuesStatusForFixVersion
            self.moveUnfixedIssuesTo = moveUnfixedIssuesTo
            self.name = name
            self.operations = operations
            self.overdue = overdue
            self.project = project
            self.projectId = projectId
            self.releaseDate = releaseDate
            self.released = released
            self.`self` = _self
            self.startDate = startDate
            self.userReleaseDate = userReleaseDate
            self.userStartDate = userStartDate
        }
    }
}

extension AtlassianJiraContracts4.Version.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts4.Version.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var approvers: [Atlassian.Jira.VersionApprover]?
        public var archived: Bool?
        public var description: String?
        public var driver: String?
        public var expand: String?
        public var id: String?
        @Named("issuesStatusForFixVersion")
        public var issuesStatusForFixVersion: Atlassian.Jira.VersionIssuesStatus?
        @Named("moveUnfixedIssuesTo")
        public var moveUnfixedIssuesTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var name: String?
        public var operations: [Atlassian.Jira.SimpleLink]?
        public var overdue: Bool?
        public var project: String?
        @Named("projectId")
        public var projectId: Int64?
        @Named("releaseDate")
        public var releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var released: Bool?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("userReleaseDate")
        public var userReleaseDate: String?
        @Named("userStartDate")
        public var userStartDate: String?

        public init(
            approvers: [Atlassian.Jira.VersionApprover]? = nil,
            archived: Bool? = nil,
            description: String? = nil,
            driver: String? = nil,
            expand: String? = nil,
            id: String? = nil,
            issuesStatusForFixVersion: Atlassian.Jira.VersionIssuesStatus? = nil,
            moveUnfixedIssuesTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            name: String? = nil,
            operations: [Atlassian.Jira.SimpleLink]? = nil,
            overdue: Bool? = nil,
            project: String? = nil,
            projectId: Int64? = nil,
            releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            released: Bool? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            userReleaseDate: String? = nil,
            userStartDate: String? = nil
        ) {
            self.approvers = approvers
            self.archived = archived
            self.description = description
            self.driver = driver
            self.expand = expand
            self.id = id
            self.issuesStatusForFixVersion = issuesStatusForFixVersion
            self.moveUnfixedIssuesTo = moveUnfixedIssuesTo
            self.name = name
            self.operations = operations
            self.overdue = overdue
            self.project = project
            self.projectId = projectId
            self.releaseDate = releaseDate
            self.released = released
            self.`self` = _self
            self.startDate = startDate
            self.userReleaseDate = userReleaseDate
            self.userStartDate = userStartDate
        }
    }
}

extension AtlassianJiraContracts4.Version.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("moveFixIssuesTo")
        public var moveFixIssuesTo: String?
        @Named("moveAffectedIssuesTo")
        public var moveAffectedIssuesTo: String?

        public init(moveFixIssuesTo: String? = nil, moveAffectedIssuesTo: String? = nil) {
            self.moveFixIssuesTo = moveFixIssuesTo
            self.moveAffectedIssuesTo = moveAffectedIssuesTo
        }
    }
}

extension AtlassianJiraContracts4.Version.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        public var after: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var position: AtlassianJiraContracts4.Version.Request.Move.Position?

        public init(after: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, position: AtlassianJiraContracts4.Version.Request.Move.Position? = nil) {
            self.after = after
            self.position = position
        }
    }
}

extension AtlassianJiraContracts4.Version.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveAndSwap: Hashable, Sendable, JSON.Coded {
        @Named("customFieldReplacementList")
        public var customFieldReplacementList: [Atlassian.Jira.CustomFieldReplacement]?
        @Named("moveAffectedIssuesTo")
        public var moveAffectedIssuesTo: Int64?
        @Named("moveFixIssuesTo")
        public var moveFixIssuesTo: Int64?

        public init(customFieldReplacementList: [Atlassian.Jira.CustomFieldReplacement]? = nil, moveAffectedIssuesTo: Int64? = nil, moveFixIssuesTo: Int64? = nil) {
            self.customFieldReplacementList = customFieldReplacementList
            self.moveAffectedIssuesTo = moveAffectedIssuesTo
            self.moveFixIssuesTo = moveFixIssuesTo
        }
    }
}

extension AtlassianJiraContracts4.Version.Request.Move.Position {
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

extension AtlassianJiraContracts4.Version.Request.Move {
    public enum Position: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case earlier
        case later
        case first
        case last
        case other(String)
    }
}
