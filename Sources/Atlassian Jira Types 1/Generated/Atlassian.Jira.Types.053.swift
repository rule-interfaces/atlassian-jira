public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultShareScope: Hashable, Sendable, JSON.Coded {
        public var scope: Atlassian.Jira.DefaultShareScope.Scope

        public init(scope: Atlassian.Jira.DefaultShareScope.Scope) {
            self.scope = scope
        }
    }
}

extension Atlassian.Jira.DefaultShareScope.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "AUTHENTICATED": .authenticated
            case "PRIVATE": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .authenticated: "AUTHENTICATED"
        case .`private`: "PRIVATE"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.DefaultShareScope {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case authenticated
        case `private`
        case other(String)
    }
}
