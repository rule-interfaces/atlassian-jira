import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueForgeDateTimeFieldPayload: Hashable, Sendable, JSON.Coded {
        public let type: Atlassian.Jira.IssueTypeDefaultValueForgeDateTimeFieldPayload.TypeValue
        @Named("dateTime")
        public var dateTime: String?
        @Named("useCurrent")
        public var useCurrent: Bool?

        public init(dateTime: String? = nil, useCurrent: Bool? = nil) {
            self.dateTime = dateTime
            self.useCurrent = useCurrent
            self.type = .forgeDatetime
        }

        private init(type: Atlassian.Jira.IssueTypeDefaultValueForgeDateTimeFieldPayload.TypeValue, dateTime: String?, useCurrent: Bool?) {
            self.type = type
            self.dateTime = dateTime
            self.useCurrent = useCurrent
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeDateTimeFieldPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueForgeDateTimeFieldPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forgeDatetime = "forge.datetime"
    }
}
