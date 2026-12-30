import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldPayload: Hashable, Sendable, JSON.Coded {
        @Named("cfType")
        public var cfType: String?
        public var description: String?
        public var name: String?
        @Named("onConflict")
        public var onConflict: Atlassian.Jira.CustomFieldPayload.OnConflict?
        public var pcri: String?
        public var scope: Atlassian.Jira.CustomFieldPayload.Scope?
        @Named("searcherKey")
        public var searcherKey: String?

        public init(
            cfType: String? = nil,
            description: String? = nil,
            name: String? = nil,
            onConflict: Atlassian.Jira.CustomFieldPayload.OnConflict? = nil,
            pcri: String? = nil,
            scope: Atlassian.Jira.CustomFieldPayload.Scope? = nil,
            searcherKey: String? = nil
        ) {
            self.cfType = cfType
            self.description = description
            self.name = name
            self.onConflict = onConflict
            self.pcri = pcri
            self.scope = scope
            self.searcherKey = searcherKey
        }
    }
}

extension Atlassian.Jira.CustomFieldPayload.OnConflict {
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

extension Atlassian.Jira.CustomFieldPayload.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "TEMPLATE": .template
            case "PROJECT": .project
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .template: "TEMPLATE"
        case .project: "PROJECT"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.CustomFieldPayload {
    public enum OnConflict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case use
        case new
        case other(String)
    }
}

extension Atlassian.Jira.CustomFieldPayload {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case template
        case project
        case other(String)
    }
}
