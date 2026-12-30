import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueSingleGroupPicker: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        @Named("groupId")
        public var groupId: String
        public var type: String

        public init(contextId: String, groupId: String, type: String) {
            self.contextId = contextId
            self.groupId = groupId
            self.type = type
        }
    }
}
