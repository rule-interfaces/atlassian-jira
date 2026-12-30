import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectCustomFieldValue: Hashable, Sendable, JSON.Coded {
        @Named("_type")
        public var type: Atlassian.Jira.ConnectCustomFieldValue.TypeValue
        @Named("fieldID")
        public var fieldId: Int64
        @Named("issueID")
        public var issueId: Int64
        public var number: Double?
        @Named("optionID")
        public var optionId: String?
        @Named("richText")
        public var richText: String?
        public var string: String?
        public var text: String?

        public init(
            type: Atlassian.Jira.ConnectCustomFieldValue.TypeValue,
            fieldId: Int64,
            issueId: Int64,
            number: Double? = nil,
            optionId: String? = nil,
            richText: String? = nil,
            string: String? = nil,
            text: String? = nil
        ) {
            self.type = type
            self.fieldId = fieldId
            self.issueId = issueId
            self.number = number
            self.optionId = optionId
            self.richText = richText
            self.string = string
            self.text = text
        }
    }
}

extension Atlassian.Jira.ConnectCustomFieldValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "StringIssueField": .stringIssueField
            case "NumberIssueField": .numberIssueField
            case "RichTextIssueField": .richTextIssueField
            case "SingleSelectIssueField": .singleSelectIssueField
            case "MultiSelectIssueField": .multiSelectIssueField
            case "TextIssueField": .textIssueField
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stringIssueField: "StringIssueField"
        case .numberIssueField: "NumberIssueField"
        case .richTextIssueField: "RichTextIssueField"
        case .singleSelectIssueField: "SingleSelectIssueField"
        case .multiSelectIssueField: "MultiSelectIssueField"
        case .textIssueField: "TextIssueField"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ConnectCustomFieldValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stringIssueField
        case numberIssueField
        case richTextIssueField
        case singleSelectIssueField
        case multiSelectIssueField
        case textIssueField
        case other(String)
    }
}
