import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionReferenceData: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("isList")
        public var isList: Atlassian.Jira.FunctionReferenceData.IsList?
        @Named("supportsListAndSingleValueOperators")
        public var supportsListAndSingleValueOperators: Atlassian.Jira.FunctionReferenceData.SupportsListAndSingleValueOperators?
        public var types: [String]?
        public var value: String?

        public init(
            displayName: String? = nil,
            isList: Atlassian.Jira.FunctionReferenceData.IsList? = nil,
            supportsListAndSingleValueOperators: Atlassian.Jira.FunctionReferenceData.SupportsListAndSingleValueOperators? = nil,
            types: [String]? = nil,
            value: String? = nil
        ) {
            self.displayName = displayName
            self.isList = isList
            self.supportsListAndSingleValueOperators = supportsListAndSingleValueOperators
            self.types = types
            self.value = value
        }
    }
}

extension Atlassian.Jira.FunctionReferenceData.IsList {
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

extension Atlassian.Jira.FunctionReferenceData.SupportsListAndSingleValueOperators {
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

extension Atlassian.Jira.FunctionReferenceData {
    public enum IsList: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Atlassian.Jira.FunctionReferenceData {
    public enum SupportsListAndSingleValueOperators: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}
