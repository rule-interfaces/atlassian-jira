public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusScope: Hashable, Sendable, JSON.Coded {
        public var type: Atlassian.Jira.StatusScope.TypeValue
        public var project: Atlassian.Jira.ProjectId?

        public init(type: Atlassian.Jira.StatusScope.TypeValue, project: Atlassian.Jira.ProjectId? = nil) {
            self.type = type
            self.project = project
        }
    }
}

extension Atlassian.Jira.StatusScope.TypeValue {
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

extension Atlassian.Jira.StatusScope {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case global
        case other(String)
    }
}
