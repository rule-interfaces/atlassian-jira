import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueMultipleGroupPickerPayload: Hashable, Sendable, JSON.Coded {
        @Named("groupIds")
        public var groupIds: [String]
        public let type: Atlassian.Jira.IssueTypeDefaultValueMultipleGroupPickerPayload.TypeValue

        public init(groupIds: [String]) {
            self.groupIds = groupIds
            self.type = .grouppickerMultiple
        }

        private init(groupIds: [String], type: Atlassian.Jira.IssueTypeDefaultValueMultipleGroupPickerPayload.TypeValue) {
            self.groupIds = groupIds
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueMultipleGroupPickerPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueMultipleGroupPickerPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case grouppickerMultiple = "grouppicker.multiple"
    }
}
