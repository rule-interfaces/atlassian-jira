import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValueMultipleOptionPayload: Hashable, Sendable, JSON.Coded {
        @Named("optionIds")
        public var optionIds: [String]
        public let type: Atlassian.Jira.IssueTypeDefaultValueMultipleOptionPayload.TypeValue

        public init(optionIds: [String]) {
            self.optionIds = optionIds
            self.type = .optionMultiple
        }

        private init(optionIds: [String], type: Atlassian.Jira.IssueTypeDefaultValueMultipleOptionPayload.TypeValue) {
            self.optionIds = optionIds
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueTypeDefaultValueMultipleOptionPayload.TypeValue {
    public var description: String { rawValue }
}

extension Atlassian.Jira.IssueTypeDefaultValueMultipleOptionPayload {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optionMultiple = "option.multiple"
    }
}
