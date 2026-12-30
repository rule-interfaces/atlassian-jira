import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectPinAction: Hashable, Sendable, JSON.Coded {
        public var action: Atlassian.Jira.ProjectPinAction.Action
        @Named("projectIdOrKey")
        public var projectIdOrKey: String

        public init(action: Atlassian.Jira.ProjectPinAction.Action, projectIdOrKey: String) {
            self.action = action
            self.projectIdOrKey = projectIdOrKey
        }
    }
}

extension Atlassian.Jira.ProjectPinAction.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PIN": .pin
            case "UNPIN": .unpin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pin: "PIN"
        case .unpin: "UNPIN"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ProjectPinAction {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pin
        case unpin
        case other(String)
    }
}
