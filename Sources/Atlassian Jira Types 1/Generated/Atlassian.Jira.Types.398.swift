import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueSingleGroupPickerPayload: Hashable, Sendable, JSON.Coded {
        @Named("groupId")
        public var groupId: String
        public let type: Atlassian.Jira.IssueTypeDefaultValueSingleGroupPickerPayload.TypeValue

        public init(groupId: String) {
            self.groupId = groupId
            self.type = .grouppickerSingle
        }

        private init(groupId: String, type: Atlassian.Jira.IssueTypeDefaultValueSingleGroupPickerPayload.TypeValue) {
            self.groupId = groupId
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueSingleGroupPickerPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueSingleGroupPickerPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case grouppickerSingle = "grouppicker.single"
    }
}
