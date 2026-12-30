import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldValueUpdate: Hashable, Sendable, JSON.Coded {
        @Named("issueIds")
        public var issueIds: [Int64]
        public var value: JSON

        public init(issueIds: [Int64], value: JSON) {
            self.issueIds = issueIds
            self.value = value
        }
    }
}
