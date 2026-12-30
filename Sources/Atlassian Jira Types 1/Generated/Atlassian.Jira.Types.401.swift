import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueDateTimePickerPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueDateTimePickerPayload.TypeValue
        @Named("dateTime")
        public var dateTime: String?
        @Named("useCurrent")
        public var useCurrent: Bool?

        public init(dateTime: String? = nil, useCurrent: Bool? = nil) {
            self.dateTime = dateTime
            self.useCurrent = useCurrent
            self.type = .datetimepicker
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueDateTimePickerPayload.TypeValue, dateTime: String?, useCurrent: Bool?) {
            self.type = type
            self.dateTime = dateTime
            self.useCurrent = useCurrent
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueDateTimePickerPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueDateTimePickerPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datetimepicker
    }
}
