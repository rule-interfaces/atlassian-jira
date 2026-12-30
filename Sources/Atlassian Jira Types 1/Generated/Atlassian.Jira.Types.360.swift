import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RolePayload: Hashable, Sendable, JSON.Coded {
        @Named("defaultActors")
        public var defaultActors: [String]?
        public var description: String?
        public var name: String?
        @Named("onConflict")
        public var onConflict: Atlassian.Jira.RolePayload.OnConflict?
        public var pcri: String?
        public var type: Atlassian.Jira.RolePayload.TypeValue?

        public init(
            defaultActors: [String]? = nil,
            description: String? = nil,
            name: String? = nil,
            onConflict: Atlassian.Jira.RolePayload.OnConflict? = nil,
            pcri: String? = nil,
            type: Atlassian.Jira.RolePayload.TypeValue? = nil
        ) {
            self.defaultActors = defaultActors
            self.description = description
            self.name = name
            self.onConflict = onConflict
            self.pcri = pcri
            self.type = type
        }
    }
}

extension Atlassian.Jira.RolePayload.OnConflict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAIL": .fail
            case "USE": .use
            case "NEW": .new
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "FAIL"
        case .use: "USE"
        case .new: "NEW"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.RolePayload.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIDDEN": .hidden
            case "VIEWABLE": .viewable
            case "AI_AGENT": .aiAgent
            case "EDITABLE": .editable
            case "GUEST": .guest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hidden: "HIDDEN"
        case .viewable: "VIEWABLE"
        case .aiAgent: "AI_AGENT"
        case .editable: "EDITABLE"
        case .guest: "GUEST"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.RolePayload {
    public enum OnConflict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case use
        case new
        case other(String)
    }
}

extension Atlassian.Jira.RolePayload {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hidden
        case viewable
        case aiAgent
        case editable
        case guest
        case other(String)
    }
}
