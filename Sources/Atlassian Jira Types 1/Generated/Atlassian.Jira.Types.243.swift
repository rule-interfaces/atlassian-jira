import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSchemeAndProjectMapping: Hashable, Sendable, JSON.Coded {
        @Named("notificationSchemeId")
        public var notificationSchemeId: String?
        @Named("projectId")
        public var projectId: String?

        public init(notificationSchemeId: String? = nil, projectId: String? = nil) {
            self.notificationSchemeId = notificationSchemeId
            self.projectId = projectId
        }
    }
}
