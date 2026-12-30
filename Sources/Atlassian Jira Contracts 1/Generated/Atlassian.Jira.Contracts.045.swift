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

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Component: Component.Interface, Sendable {
        public protocol Interface {
            var relatedIssueCounts: AtlassianJiraContracts1.Component.RelatedIssueCounts { get }
            func list(_ query: AtlassianJiraContracts1.Component.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ComponentPage
            func create(_ request: AtlassianJiraContracts1.Component.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectComponent
            func get(id: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectComponent
            func update(id: String, _ request: AtlassianJiraContracts1.Component.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectComponent
            func delete(id: String, _ query: AtlassianJiraContracts1.Component.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Component: HTTP.Interface {}

extension AtlassianJiraContracts1.Component.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/component"
        HTTP.Query.form(AtlassianJiraContracts1.Component.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Component.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/component"
        HTTP.Body.json(AtlassianJiraContracts1.Component.Request.Create.self)
    }
}

extension AtlassianJiraContracts1.Component.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/component"
        \.id
    }
}

extension AtlassianJiraContracts1.Component.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/component"
        \.id
        HTTP.Body.json(AtlassianJiraContracts1.Component.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Component.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/component"
        \.id
        HTTP.Query.form(AtlassianJiraContracts1.Component.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts1.Component {
    public enum Request {}
}

extension AtlassianJiraContracts1.Component.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectIdsOrKeys")
        public var projectIdsOrKeys: [String]?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("orderBy")
        public var orderBy: String?
        public var query: String?

        public init(projectIdsOrKeys: [String]? = nil, startAt: Int64? = nil, maxResults: Int32? = nil, orderBy: String? = nil, query: String? = nil) {
            self.projectIdsOrKeys = projectIdsOrKeys
            self.startAt = startAt
            self.maxResults = maxResults
            self.orderBy = orderBy
            self.query = query
        }
    }
}

extension AtlassianJiraContracts1.Component.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ari: String?
        public var assignee: Atlassian.Jira.User?
        @Named("assigneeType")
        public var assigneeType: AtlassianJiraContracts1.Component.Request.Create.AssigneeType?
        public var description: String?
        public var id: String?
        @Named("isAssigneeTypeValid")
        public var isAssigneeTypeValid: Bool?
        public var lead: Atlassian.Jira.User?
        @Named("leadAccountId")
        public var leadAccountId: String?
        @Named("leadUserName")
        public var leadUserName: String?
        public var metadata: [String: String]?
        public var name: String?
        public var project: String?
        @Named("projectId")
        public var projectId: Int64?
        @Named("realAssignee")
        public var realAssignee: Atlassian.Jira.User?
        @Named("realAssigneeType")
        public var realAssigneeType: AtlassianJiraContracts1.Component.Request.Create.RealAssigneeType?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        @inline(never)
        public init(
            ari: String? = nil,
            assignee: Atlassian.Jira.User? = nil,
            assigneeType: AtlassianJiraContracts1.Component.Request.Create.AssigneeType? = nil,
            description: String? = nil,
            id: String? = nil,
            isAssigneeTypeValid: Bool? = nil,
            lead: Atlassian.Jira.User? = nil,
            leadAccountId: String? = nil,
            leadUserName: String? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            project: String? = nil,
            projectId: Int64? = nil,
            realAssignee: Atlassian.Jira.User? = nil,
            realAssigneeType: AtlassianJiraContracts1.Component.Request.Create.RealAssigneeType? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.ari = ari
            self.assignee = assignee
            self.assigneeType = assigneeType
            self.description = description
            self.id = id
            self.isAssigneeTypeValid = isAssigneeTypeValid
            self.lead = lead
            self.leadAccountId = leadAccountId
            self.leadUserName = leadUserName
            self.metadata = metadata
            self.name = name
            self.project = project
            self.projectId = projectId
            self.realAssignee = realAssignee
            self.realAssigneeType = realAssigneeType
            self.`self` = _self
        }
    }
}

extension AtlassianJiraContracts1.Component.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ari: String?
        public var assignee: Atlassian.Jira.User?
        @Named("assigneeType")
        public var assigneeType: AtlassianJiraContracts1.Component.Request.Update.AssigneeType?
        public var description: String?
        public var id: String?
        @Named("isAssigneeTypeValid")
        public var isAssigneeTypeValid: Bool?
        public var lead: Atlassian.Jira.User?
        @Named("leadAccountId")
        public var leadAccountId: String?
        @Named("leadUserName")
        public var leadUserName: String?
        public var metadata: [String: String]?
        public var name: String?
        public var project: String?
        @Named("projectId")
        public var projectId: Int64?
        @Named("realAssignee")
        public var realAssignee: Atlassian.Jira.User?
        @Named("realAssigneeType")
        public var realAssigneeType: AtlassianJiraContracts1.Component.Request.Update.RealAssigneeType?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        @inline(never)
        public init(
            ari: String? = nil,
            assignee: Atlassian.Jira.User? = nil,
            assigneeType: AtlassianJiraContracts1.Component.Request.Update.AssigneeType? = nil,
            description: String? = nil,
            id: String? = nil,
            isAssigneeTypeValid: Bool? = nil,
            lead: Atlassian.Jira.User? = nil,
            leadAccountId: String? = nil,
            leadUserName: String? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            project: String? = nil,
            projectId: Int64? = nil,
            realAssignee: Atlassian.Jira.User? = nil,
            realAssigneeType: AtlassianJiraContracts1.Component.Request.Update.RealAssigneeType? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.ari = ari
            self.assignee = assignee
            self.assigneeType = assigneeType
            self.description = description
            self.id = id
            self.isAssigneeTypeValid = isAssigneeTypeValid
            self.lead = lead
            self.leadAccountId = leadAccountId
            self.leadUserName = leadUserName
            self.metadata = metadata
            self.name = name
            self.project = project
            self.projectId = projectId
            self.realAssignee = realAssignee
            self.realAssigneeType = realAssigneeType
            self.`self` = _self
        }
    }
}

extension AtlassianJiraContracts1.Component.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("moveIssuesTo")
        public var moveIssuesTo: String?

        public init(moveIssuesTo: String? = nil) {
            self.moveIssuesTo = moveIssuesTo
        }
    }
}

extension AtlassianJiraContracts1.Component.Request.Create.AssigneeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT_DEFAULT": .projectDefault
            case "COMPONENT_LEAD": .componentLead
            case "PROJECT_LEAD": .projectLead
            case "UNASSIGNED": .unassigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectDefault: "PROJECT_DEFAULT"
        case .componentLead: "COMPONENT_LEAD"
        case .projectLead: "PROJECT_LEAD"
        case .unassigned: "UNASSIGNED"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts1.Component.Request.Create.RealAssigneeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT_DEFAULT": .projectDefault
            case "COMPONENT_LEAD": .componentLead
            case "PROJECT_LEAD": .projectLead
            case "UNASSIGNED": .unassigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectDefault: "PROJECT_DEFAULT"
        case .componentLead: "COMPONENT_LEAD"
        case .projectLead: "PROJECT_LEAD"
        case .unassigned: "UNASSIGNED"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts1.Component.Request.Create {
    public enum AssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectDefault
        case componentLead
        case projectLead
        case unassigned
        case other(String)
    }
}

extension AtlassianJiraContracts1.Component.Request.Create {
    public enum RealAssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectDefault
        case componentLead
        case projectLead
        case unassigned
        case other(String)
    }
}

extension AtlassianJiraContracts1.Component.Request.Update.AssigneeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT_DEFAULT": .projectDefault
            case "COMPONENT_LEAD": .componentLead
            case "PROJECT_LEAD": .projectLead
            case "UNASSIGNED": .unassigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectDefault: "PROJECT_DEFAULT"
        case .componentLead: "COMPONENT_LEAD"
        case .projectLead: "PROJECT_LEAD"
        case .unassigned: "UNASSIGNED"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts1.Component.Request.Update.RealAssigneeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT_DEFAULT": .projectDefault
            case "COMPONENT_LEAD": .componentLead
            case "PROJECT_LEAD": .projectLead
            case "UNASSIGNED": .unassigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectDefault: "PROJECT_DEFAULT"
        case .componentLead: "COMPONENT_LEAD"
        case .projectLead: "PROJECT_LEAD"
        case .unassigned: "UNASSIGNED"
        case .other(let value): value
        }
    }
}

extension AtlassianJiraContracts1.Component.Request.Update {
    public enum AssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectDefault
        case componentLead
        case projectLead
        case unassigned
        case other(String)
    }
}

extension AtlassianJiraContracts1.Component.Request.Update {
    public enum RealAssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectDefault
        case componentLead
        case projectLead
        case unassigned
        case other(String)
    }
}
