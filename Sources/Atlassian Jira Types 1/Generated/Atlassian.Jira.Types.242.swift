import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserPermission: Hashable, Sendable, JSON.Coded {
        @Named("deprecatedKey")
        public var deprecatedKey: Bool?
        public var description: String?
        @Named("havePermission")
        public var havePermission: Bool?
        public var id: String?
        public var key: String?
        public var name: String?
        public var type: Atlassian.Jira.UserPermission.TypeValue?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            deprecatedKey: Bool? = nil,
            description: String? = nil,
            havePermission: Bool? = nil,
            id: String? = nil,
            key: String? = nil,
            name: String? = nil,
            type: Atlassian.Jira.UserPermission.TypeValue? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.deprecatedKey = deprecatedKey
            self.description = description
            self.havePermission = havePermission
            self.id = id
            self.key = key
            self.name = name
            self.type = type
            self.additional = additional
        }
    }
}

extension Atlassian.Jira.UserPermission.TypeValue {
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

extension Atlassian.Jira.UserPermission {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case project
        case other(String)
    }
}
