import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentArchiveImpl: Hashable, Sendable, JSON.Coded {
        public var entries: [Atlassian.Jira.AttachmentArchiveEntry]?
        @Named("totalEntryCount")
        public var totalEntryCount: Int32?

        public init(entries: [Atlassian.Jira.AttachmentArchiveEntry]? = nil, totalEntryCount: Int32? = nil) {
            self.entries = entries
            self.totalEntryCount = totalEntryCount
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmittedBulkOperation: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String?

        public init(taskId: String? = nil) {
            self.taskId = taskId
        }
    }
}
