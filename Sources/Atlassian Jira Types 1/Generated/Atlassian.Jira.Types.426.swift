import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardLayoutField: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String?
        public var id: Int64?
        public var mode: Atlassian.Jira.CardLayoutField.Mode?
        public var position: Int32?

        public init(fieldId: String? = nil, id: Int64? = nil, mode: Atlassian.Jira.CardLayoutField.Mode? = nil, position: Int32? = nil) {
            self.fieldId = fieldId
            self.id = id
            self.mode = mode
            self.position = position
        }
    }
}

extension Atlassian.Jira.CardLayoutField.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PLAN": .plan
            case "WORK": .work
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plan: "PLAN"
        case .work: "WORK"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.CardLayoutField {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case work
        case other(String)
    }
}
