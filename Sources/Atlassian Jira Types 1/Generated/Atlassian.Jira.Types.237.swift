import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldReferenceData: Hashable, Sendable, JSON.Coded {
        public var auto: Atlassian.Jira.FieldReferenceData.Auto?
        public var cfid: String?
        public var deprecated: Atlassian.Jira.FieldReferenceData.Deprecated?
        @Named("deprecatedSearcherKey")
        public var deprecatedSearcherKey: String?
        @Named("displayName")
        public var displayName: String?
        public var operators: [String]?
        public var orderable: Atlassian.Jira.FieldReferenceData.Orderable?
        public var searchable: Atlassian.Jira.FieldReferenceData.Searchable?
        public var types: [String]?
        public var value: String?

        public init(
            auto: Atlassian.Jira.FieldReferenceData.Auto? = nil,
            cfid: String? = nil,
            deprecated: Atlassian.Jira.FieldReferenceData.Deprecated? = nil,
            deprecatedSearcherKey: String? = nil,
            displayName: String? = nil,
            operators: [String]? = nil,
            orderable: Atlassian.Jira.FieldReferenceData.Orderable? = nil,
            searchable: Atlassian.Jira.FieldReferenceData.Searchable? = nil,
            types: [String]? = nil,
            value: String? = nil
        ) {
            self.auto = auto
            self.cfid = cfid
            self.deprecated = deprecated
            self.deprecatedSearcherKey = deprecatedSearcherKey
            self.displayName = displayName
            self.operators = operators
            self.orderable = orderable
            self.searchable = searchable
            self.types = types
            self.value = value
        }
    }
}

extension Atlassian.Jira.FieldReferenceData.Auto {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.FieldReferenceData.Deprecated {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.FieldReferenceData.Orderable {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.FieldReferenceData.Searchable {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.FieldReferenceData {
    public enum Auto: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Atlassian.Jira.FieldReferenceData {
    public enum Deprecated: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Atlassian.Jira.FieldReferenceData {
    public enum Orderable: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Atlassian.Jira.FieldReferenceData {
    public enum Searchable: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}
