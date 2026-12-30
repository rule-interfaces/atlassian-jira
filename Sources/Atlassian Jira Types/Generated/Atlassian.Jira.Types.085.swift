public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachment: Hashable, Sendable, JSON.Coded {
        public var author: Atlassian.Jira.UserDetails?
        public var content: String?
        public var created: Atlassian.Jira.Attachment.Created?
        public var filename: String?
        public var id: String?
        @Named("mimeType")
        public var mimeType: String?
        public var `self`: String?
        public var size: Int64?
        public var thumbnail: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            author: Atlassian.Jira.UserDetails? = nil,
            content: String? = nil,
            created: Atlassian.Jira.Attachment.Created? = nil,
            filename: String? = nil,
            id: String? = nil,
            mimeType: String? = nil,
            self _self: String? = nil,
            size: Int64? = nil,
            thumbnail: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.author = author
            self.content = content
            self.created = created
            self.filename = filename
            self.id = id
            self.mimeType = mimeType
            self.`self` = _self
            self.size = size
            self.thumbnail = thumbnail
            self.additional = additional
        }
    }
}

extension Atlassian.Jira.Attachment.Created {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Atlassian.Jira.Attachment {
    public enum Created: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case integer(Int64)
        case other(JSON)
    }
}
