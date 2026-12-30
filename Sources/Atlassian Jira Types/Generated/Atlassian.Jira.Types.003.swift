public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentMetadata: Hashable, Sendable, JSON.Coded {
        public var author: Atlassian.Jira.User?
        public var content: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filename: String?
        public var id: Int64?
        @Named("mimeType")
        public var mimeType: String?
        public var properties: [String: JSON]?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var size: Int64?
        public var thumbnail: String?

        public init(
            author: Atlassian.Jira.User? = nil,
            content: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filename: String? = nil,
            id: Int64? = nil,
            mimeType: String? = nil,
            properties: [String: JSON]? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            size: Int64? = nil,
            thumbnail: String? = nil
        ) {
            self.author = author
            self.content = content
            self.created = created
            self.filename = filename
            self.id = id
            self.mimeType = mimeType
            self.properties = properties
            self.`self` = _self
            self.size = size
            self.thumbnail = thumbnail
        }
    }
}
