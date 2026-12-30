public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        public var project: Atlassian.Jira.ProjectDetails?
        public var type: Atlassian.Jira.Scope.TypeValue?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(project: Atlassian.Jira.ProjectDetails? = nil, type: Atlassian.Jira.Scope.TypeValue? = nil, additional: [String: JSON] = [:]) {
            self.project = project
            self.type = type
            self.additional = additional
        }
    }
}

extension Atlassian.Jira.Scope.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT": .project
            case "TEMPLATE": .template
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .project: "PROJECT"
        case .template: "TEMPLATE"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.Scope {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case template
        case other(String)
    }
}
