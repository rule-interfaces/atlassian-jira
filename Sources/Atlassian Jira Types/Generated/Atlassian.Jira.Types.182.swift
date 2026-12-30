public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowCapabilities: Hashable, Sendable, JSON.Coded {
        @Named("connectRules")
        public var connectRules: [Atlassian.Jira.AvailableWorkflowConnectRule]?
        @Named("editorScope")
        public var editorScope: Atlassian.Jira.WorkflowCapabilities.EditorScope?
        @Named("forgeRules")
        public var forgeRules: [Atlassian.Jira.AvailableWorkflowForgeRule]?
        @Named("projectTypes")
        public var projectTypes: [Atlassian.Jira.WorkflowCapabilities.ProjectTypes]?
        @Named("systemRules")
        public var systemRules: [Atlassian.Jira.AvailableWorkflowSystemRule]?
        @Named("triggerRules")
        public var triggerRules: [Atlassian.Jira.AvailableWorkflowTriggers]?

        public init(
            connectRules: [Atlassian.Jira.AvailableWorkflowConnectRule]? = nil,
            editorScope: Atlassian.Jira.WorkflowCapabilities.EditorScope? = nil,
            forgeRules: [Atlassian.Jira.AvailableWorkflowForgeRule]? = nil,
            projectTypes: [Atlassian.Jira.WorkflowCapabilities.ProjectTypes]? = nil,
            systemRules: [Atlassian.Jira.AvailableWorkflowSystemRule]? = nil,
            triggerRules: [Atlassian.Jira.AvailableWorkflowTriggers]? = nil
        ) {
            self.connectRules = connectRules
            self.editorScope = editorScope
            self.forgeRules = forgeRules
            self.projectTypes = projectTypes
            self.systemRules = systemRules
            self.triggerRules = triggerRules
        }
    }
}

extension Atlassian.Jira.WorkflowCapabilities.EditorScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT": .project
            case "GLOBAL": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .project: "PROJECT"
        case .global: "GLOBAL"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.WorkflowCapabilities.ProjectTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "software": .software
            case "service_desk": .serviceDesk
            case "product_discovery": .productDiscovery
            case "business": .business
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .software: "software"
        case .serviceDesk: "service_desk"
        case .productDiscovery: "product_discovery"
        case .business: "business"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.WorkflowCapabilities {
    public enum EditorScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case global
        case other(String)
    }
}

extension Atlassian.Jira.WorkflowCapabilities {
    public enum ProjectTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case software
        case serviceDesk
        case productDiscovery
        case business
        case unknown
        case other(String)
    }
}
