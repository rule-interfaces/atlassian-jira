public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowPreviewScope: Hashable, Sendable, JSON.Coded {
        public var project: Atlassian.Jira.WorkflowProjectIdScope?
        public var type: Atlassian.Jira.WorkflowPreviewScope.TypeValue?

        public init(project: Atlassian.Jira.WorkflowProjectIdScope? = nil, type: Atlassian.Jira.WorkflowPreviewScope.TypeValue? = nil) {
            self.project = project
            self.type = type
        }
    }
}

extension Atlassian.Jira.WorkflowPreviewScope.TypeValue {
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

extension Atlassian.Jira.WorkflowPreviewScope {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case global
        case other(String)
    }
}
