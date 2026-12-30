public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScopePayload: Hashable, Sendable, JSON.Coded {
        public var type: Atlassian.Jira.ScopePayload.TypeValue?

        public init(type: Atlassian.Jira.ScopePayload.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Atlassian.Jira.ScopePayload.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "PROJECT": .project
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .project: "PROJECT"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ScopePayload {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case project
        case other(String)
    }
}
