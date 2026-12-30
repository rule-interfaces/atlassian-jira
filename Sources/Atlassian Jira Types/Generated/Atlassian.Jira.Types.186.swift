public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowScope: Hashable, Sendable, JSON.Coded {
        public var project: Atlassian.Jira.ProjectId?
        public var type: Atlassian.Jira.WorkflowScope.TypeValue?

        public init(project: Atlassian.Jira.ProjectId? = nil, type: Atlassian.Jira.WorkflowScope.TypeValue? = nil) {
            self.project = project
            self.type = type
        }
    }
}

extension Atlassian.Jira.WorkflowScope.TypeValue {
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

extension Atlassian.Jira.WorkflowScope {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case global
        case other(String)
    }
}
