import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraComponentField: Hashable, Sendable, JSON.Coded {
        @Named("componentId")
        public var componentId: Int64

        public init(componentId: Int64) {
            self.componentId = componentId
        }
    }
}
