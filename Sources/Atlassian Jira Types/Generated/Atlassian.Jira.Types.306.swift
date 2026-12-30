public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeDefaultValue: Hashable, Sendable, JSON.Coded {
        @Named("isAnyIssueType")
        public var isAnyIssueType: Bool?
        @Named("issueTypeId")
        public var issueTypeId: String?
        public var value: Atlassian.Jira.IssueTypeDefaultValuePayload?

        public init(isAnyIssueType: Bool? = nil, issueTypeId: String? = nil, value: Atlassian.Jira.IssueTypeDefaultValuePayload? = nil) {
            self.isAnyIssueType = isAnyIssueType
            self.issueTypeId = issueTypeId
            self.value = value
        }
    }
}
