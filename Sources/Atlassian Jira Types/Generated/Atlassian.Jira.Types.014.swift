public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectComponent: Hashable, Sendable, JSON.Coded {
        public var ari: String?
        public var assignee: Atlassian.Jira.User?
        @Named("assigneeType")
        public var assigneeType: Atlassian.Jira.ProjectComponent.AssigneeType?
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
        public var realAssigneeType: Atlassian.Jira.ProjectComponent.RealAssigneeType?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        @inline(never)
        public init(
            ari: String? = nil,
            assignee: Atlassian.Jira.User? = nil,
            assigneeType: Atlassian.Jira.ProjectComponent.AssigneeType? = nil,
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
            realAssigneeType: Atlassian.Jira.ProjectComponent.RealAssigneeType? = nil,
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

extension Atlassian.Jira.ProjectComponent.AssigneeType {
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

extension Atlassian.Jira.ProjectComponent.RealAssigneeType {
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

extension Atlassian.Jira.ProjectComponent {
    public enum AssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectDefault
        case componentLead
        case projectLead
        case unassigned
        case other(String)
    }
}

extension Atlassian.Jira.ProjectComponent {
    public enum RealAssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectDefault
        case componentLead
        case projectLead
        case unassigned
        case other(String)
    }
}
