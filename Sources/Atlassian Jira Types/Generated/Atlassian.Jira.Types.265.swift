public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentWithIssueCount: Hashable, Sendable, JSON.Coded {
        public var assignee: Atlassian.Jira.User?
        @Named("assigneeType")
        public var assigneeType: Atlassian.Jira.ComponentWithIssueCount.AssigneeType?
        public var description: String?
        public var id: String?
        @Named("isAssigneeTypeValid")
        public var isAssigneeTypeValid: Bool?
        @Named("issueCount")
        public var issueCount: Int64?
        public var lead: Atlassian.Jira.User?
        public var name: String?
        public var project: String?
        @Named("projectId")
        public var projectId: Int64?
        @Named("realAssignee")
        public var realAssignee: Atlassian.Jira.User?
        @Named("realAssigneeType")
        public var realAssigneeType: Atlassian.Jira.ComponentWithIssueCount.RealAssigneeType?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        @inline(never)
        public init(
            assignee: Atlassian.Jira.User? = nil,
            assigneeType: Atlassian.Jira.ComponentWithIssueCount.AssigneeType? = nil,
            description: String? = nil,
            id: String? = nil,
            isAssigneeTypeValid: Bool? = nil,
            issueCount: Int64? = nil,
            lead: Atlassian.Jira.User? = nil,
            name: String? = nil,
            project: String? = nil,
            projectId: Int64? = nil,
            realAssignee: Atlassian.Jira.User? = nil,
            realAssigneeType: Atlassian.Jira.ComponentWithIssueCount.RealAssigneeType? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.assignee = assignee
            self.assigneeType = assigneeType
            self.description = description
            self.id = id
            self.isAssigneeTypeValid = isAssigneeTypeValid
            self.issueCount = issueCount
            self.lead = lead
            self.name = name
            self.project = project
            self.projectId = projectId
            self.realAssignee = realAssignee
            self.realAssigneeType = realAssigneeType
            self.`self` = _self
        }
    }
}

extension Atlassian.Jira.ComponentWithIssueCount.AssigneeType {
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

extension Atlassian.Jira.ComponentWithIssueCount.RealAssigneeType {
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

extension Atlassian.Jira.ComponentWithIssueCount {
    public enum AssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectDefault
        case componentLead
        case projectLead
        case unassigned
        case other(String)
    }
}

extension Atlassian.Jira.ComponentWithIssueCount {
    public enum RealAssigneeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectDefault
        case componentLead
        case projectLead
        case unassigned
        case other(String)
    }
}
