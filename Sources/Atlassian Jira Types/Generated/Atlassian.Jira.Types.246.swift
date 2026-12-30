public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Changelog: Hashable, Sendable, JSON.Coded {
        public var author: Atlassian.Jira.UserDetails?
        public var created: Atlassian.Jira.Changelog.Created?
        @Named("historyMetadata")
        public var historyMetadata: Atlassian.Jira.HistoryMetadata?
        public var id: String?
        public var items: [Atlassian.Jira.ChangeDetails]?

        @inline(never)
        public init(
            author: Atlassian.Jira.UserDetails? = nil,
            created: Atlassian.Jira.Changelog.Created? = nil,
            historyMetadata: Atlassian.Jira.HistoryMetadata? = nil,
            id: String? = nil,
            items: [Atlassian.Jira.ChangeDetails]? = nil
        ) {
            self.author = author
            self.created = created
            self.historyMetadata = historyMetadata
            self.id = id
            self.items = items
        }
    }
}

extension Atlassian.Jira.Changelog.Created {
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

extension Atlassian.Jira.Changelog {
    public enum Created: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case integer(Int64)
        case other(JSON)
    }
}
