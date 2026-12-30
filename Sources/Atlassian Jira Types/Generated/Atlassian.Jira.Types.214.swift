public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraMultiSelectComponentField: Hashable, Sendable, JSON.Coded {
        @Named("bulkEditMultiSelectFieldOption")
        public var bulkEditMultiSelectFieldOption: Atlassian.Jira.JiraMultiSelectComponentField.BulkEditMultiSelectFieldOption
        public var components: [Atlassian.Jira.JiraComponentField]
        @Named("fieldId")
        public var fieldId: String

        public init(bulkEditMultiSelectFieldOption: Atlassian.Jira.JiraMultiSelectComponentField.BulkEditMultiSelectFieldOption, components: [Atlassian.Jira.JiraComponentField], fieldId: String) {
            self.bulkEditMultiSelectFieldOption = bulkEditMultiSelectFieldOption
            self.components = components
            self.fieldId = fieldId
        }
    }
}

extension Atlassian.Jira.JiraMultiSelectComponentField.BulkEditMultiSelectFieldOption {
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

extension Atlassian.Jira.JiraMultiSelectComponentField {
    public enum BulkEditMultiSelectFieldOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case replace
        case removeAll
        case other(String)
    }
}
