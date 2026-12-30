import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForgePanelProjectPinAsyncResponse: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String?

        public init(taskId: String? = nil) {
            self.taskId = taskId
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForgePanelProjectPinStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("moduleId")
        public var moduleId: String?
        public var statuses: [Atlassian.Jira.ForgePanelProjectPinStatus]?

        public init(moduleId: String? = nil, statuses: [Atlassian.Jira.ForgePanelProjectPinStatus]? = nil) {
            self.moduleId = moduleId
            self.statuses = statuses
        }
    }
}
