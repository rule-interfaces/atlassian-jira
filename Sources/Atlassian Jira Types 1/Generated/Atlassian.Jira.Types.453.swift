public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JqlQueryFieldEntityProperty: Hashable, Sendable, JSON.Coded {
        public var entity: String
        public var key: String
        public var path: String
        public var type: Atlassian.Jira.JqlQueryFieldEntityProperty.TypeValue?

        public init(entity: String, key: String, path: String, type: Atlassian.Jira.JqlQueryFieldEntityProperty.TypeValue? = nil) {
            self.entity = entity
            self.key = key
            self.path = path
            self.type = type
        }
    }
}

extension Atlassian.Jira.JqlQueryFieldEntityProperty.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "string": .string
            case "text": .text
            case "date": .date
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .string: "string"
        case .text: "text"
        case .date: "date"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.JqlQueryFieldEntityProperty {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case string
        case text
        case date
        case user
        case other(String)
    }
}
