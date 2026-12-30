import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraDurationField: Hashable, Sendable, JSON.Coded {
        @Named("originalEstimateField")
        public var originalEstimateField: String

        public init(originalEstimateField: String) {
            self.originalEstimateField = originalEstimateField
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraPriorityField: Hashable, Sendable, JSON.Coded {
        @Named("priorityId")
        public var priorityId: String

        public init(priorityId: String) {
            self.priorityId = priorityId
        }
    }
}
