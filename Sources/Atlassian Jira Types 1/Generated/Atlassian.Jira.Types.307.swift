import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraLabelsInput: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraGroupInput: Hashable, Sendable, JSON.Coded {
        @Named("groupName")
        public var groupName: String

        public init(groupName: String) {
            self.groupName = groupName
        }
    }
}
