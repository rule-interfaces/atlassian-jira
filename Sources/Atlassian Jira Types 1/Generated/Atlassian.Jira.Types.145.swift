import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentArchiveItemReadable: Hashable, Sendable, JSON.Coded {
        public var index: Int64?
        public var label: String?
        @Named("mediaType")
        public var mediaType: String?
        public var path: String?
        public var size: String?

        public init(index: Int64? = nil, label: String? = nil, mediaType: String? = nil, path: String? = nil, size: String? = nil) {
            self.index = index
            self.label = label
            self.mediaType = mediaType
            self.path = path
            self.size = size
        }
    }
}
