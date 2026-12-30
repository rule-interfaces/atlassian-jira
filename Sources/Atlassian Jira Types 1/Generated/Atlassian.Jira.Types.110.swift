import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiModificationContextDetails: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("isAvailable")
        public var isAvailable: Bool?
        @Named("issueTypeId")
        public var issueTypeId: String?
        @Named("portalId")
        public var portalId: String?
        @Named("projectId")
        public var projectId: String?
        @Named("requestTypeId")
        public var requestTypeId: String?
        @Named("viewType")
        public var viewType: Atlassian.Jira.UiModificationContextDetails.ViewType?

        public init(
            id: String? = nil,
            isAvailable: Bool? = nil,
            issueTypeId: String? = nil,
            portalId: String? = nil,
            projectId: String? = nil,
            requestTypeId: String? = nil,
            viewType: Atlassian.Jira.UiModificationContextDetails.ViewType? = nil
        ) {
            self.id = id
            self.isAvailable = isAvailable
            self.issueTypeId = issueTypeId
            self.portalId = portalId
            self.projectId = projectId
            self.requestTypeId = requestTypeId
            self.viewType = viewType
        }
    }
}

extension Atlassian.Jira.UiModificationContextDetails.ViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GIC": .gic
            case "IssueView": .issueView
            case "IssueTransition": .issueTransition
            case "JSMRequestCreate": .jsmRequestCreate
            case "GICAgentView": .gicAgentView
            case "IssueViewAgentView": .issueViewAgentView
            case "IssueTransitionAgentView": .issueTransitionAgentView
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gic: "GIC"
        case .issueView: "IssueView"
        case .issueTransition: "IssueTransition"
        case .jsmRequestCreate: "JSMRequestCreate"
        case .gicAgentView: "GICAgentView"
        case .issueViewAgentView: "IssueViewAgentView"
        case .issueTransitionAgentView: "IssueTransitionAgentView"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.UiModificationContextDetails {
    public enum ViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gic
        case issueView
        case issueTransition
        case jsmRequestCreate
        case gicAgentView
        case issueViewAgentView
        case issueTransitionAgentView
        case other(String)
    }
}
