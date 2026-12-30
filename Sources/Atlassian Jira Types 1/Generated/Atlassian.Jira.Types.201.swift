import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueForgeMultiGroupField: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        @Named("groupIds")
        public var groupIds: [String]
        public var type: String

        public init(contextId: String, groupIds: [String], type: String) {
            self.contextId = contextId
            self.groupIds = groupIds
            self.type = type
        }
    }
}
