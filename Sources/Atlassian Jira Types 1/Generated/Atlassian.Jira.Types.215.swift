import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupDetails: Hashable, Sendable, JSON.Coded {
        @Named("groupId")
        public var groupId: String?
        public var name: String?

        public init(groupId: String? = nil, name: String? = nil) {
            self.groupId = groupId
            self.name = name
        }
    }
}
