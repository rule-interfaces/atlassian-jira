import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentArchiveMetadataReadable: Hashable, Sendable, JSON.Coded {
        public var entries: [Atlassian.Jira.AttachmentArchiveItemReadable]?
        public var id: Int64?
        @Named("mediaType")
        public var mediaType: String?
        public var name: String?
        @Named("totalEntryCount")
        public var totalEntryCount: Int64?

        public init(entries: [Atlassian.Jira.AttachmentArchiveItemReadable]? = nil, id: Int64? = nil, mediaType: String? = nil, name: String? = nil, totalEntryCount: Int64? = nil) {
            self.entries = entries
            self.id = id
            self.mediaType = mediaType
            self.name = name
            self.totalEntryCount = totalEntryCount
        }
    }
}
