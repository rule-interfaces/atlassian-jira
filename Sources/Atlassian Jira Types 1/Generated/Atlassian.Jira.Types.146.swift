import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentArchiveEntry: Hashable, Sendable, JSON.Coded {
        @Named("abbreviatedName")
        public var abbreviatedName: String?
        @Named("entryIndex")
        public var entryIndex: Int64?
        @Named("mediaType")
        public var mediaType: String?
        public var name: String?
        public var size: Int64?

        public init(abbreviatedName: String? = nil, entryIndex: Int64? = nil, mediaType: String? = nil, name: String? = nil, size: Int64? = nil) {
            self.abbreviatedName = abbreviatedName
            self.entryIndex = entryIndex
            self.mediaType = mediaType
            self.name = name
            self.size = size
        }
    }
}
