public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraLabelsField: Hashable, Sendable, JSON.Coded {
        @Named("bulkEditMultiSelectFieldOption")
        public var bulkEditMultiSelectFieldOption: Atlassian.Jira.JiraLabelsField.BulkEditMultiSelectFieldOption
        @Named("fieldId")
        public var fieldId: String
        public var labels: [Atlassian.Jira.JiraLabelsInput]
        @Named("labelProperties")
        public var labelProperties: [Atlassian.Jira.JiraLabelPropertiesInputJackson1]?

        public init(
            bulkEditMultiSelectFieldOption: Atlassian.Jira.JiraLabelsField.BulkEditMultiSelectFieldOption,
            fieldId: String,
            labels: [Atlassian.Jira.JiraLabelsInput],
            labelProperties: [Atlassian.Jira.JiraLabelPropertiesInputJackson1]? = nil
        ) {
            self.bulkEditMultiSelectFieldOption = bulkEditMultiSelectFieldOption
            self.fieldId = fieldId
            self.labels = labels
            self.labelProperties = labelProperties
        }
    }
}

extension Atlassian.Jira.JiraLabelsField.BulkEditMultiSelectFieldOption {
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

extension Atlassian.Jira.JiraLabelsField {
    public enum BulkEditMultiSelectFieldOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case replace
        case removeAll
        case other(String)
    }
}
