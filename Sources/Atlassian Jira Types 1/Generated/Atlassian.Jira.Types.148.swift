import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueBulkEditField: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("fieldOptions")
        public var fieldOptions: [JSON]?
        public var id: String?
        @Named("isRequired")
        public var isRequired: Bool?
        @Named("multiSelectFieldOptions")
        public var multiSelectFieldOptions: [Atlassian.Jira.IssueBulkEditField.MultiSelectFieldOptions]?
        public var name: String?
        @Named("searchUrl")
        public var searchUrl: String?
        public var type: String?
        @Named("unavailableMessage")
        public var unavailableMessage: String?

        public init(
            description: String? = nil,
            fieldOptions: [JSON]? = nil,
            id: String? = nil,
            isRequired: Bool? = nil,
            multiSelectFieldOptions: [Atlassian.Jira.IssueBulkEditField.MultiSelectFieldOptions]? = nil,
            name: String? = nil,
            searchUrl: String? = nil,
            type: String? = nil,
            unavailableMessage: String? = nil
        ) {
            self.description = description
            self.fieldOptions = fieldOptions
            self.id = id
            self.isRequired = isRequired
            self.multiSelectFieldOptions = multiSelectFieldOptions
            self.name = name
            self.searchUrl = searchUrl
            self.type = type
            self.unavailableMessage = unavailableMessage
        }
    }
}

extension Atlassian.Jira.IssueBulkEditField.MultiSelectFieldOptions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "REMOVE": .remove
            case "REPLACE": .replace
            case "REMOVE_ALL": .removeAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .remove: "REMOVE"
        case .replace: "REPLACE"
        case .removeAll: "REMOVE_ALL"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.IssueBulkEditField {
    public enum MultiSelectFieldOptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case replace
        case removeAll
        case other(String)
    }
}
