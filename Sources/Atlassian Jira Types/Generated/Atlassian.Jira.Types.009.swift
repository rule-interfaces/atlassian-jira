public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationProgress: Hashable, Sendable, JSON.Coded {
        public var created: Atlassian.Jira.BulkOperationProgress.Created?
        @Named("failedAccessibleIssues")
        public var failedAccessibleIssues: [String: [String]]?
        @Named("invalidOrInaccessibleIssueCount")
        public var invalidOrInaccessibleIssueCount: Int32?
        @Named("processedAccessibleIssues")
        public var processedAccessibleIssues: [Int64]?
        @Named("progressPercent")
        public var progressPercent: Int64?
        public var started: Atlassian.Jira.BulkOperationProgress.Started?
        public var status: Atlassian.Jira.BulkOperationProgress.Status?
        @Named("submittedBy")
        public var submittedBy: Atlassian.Jira.User?
        @Named("taskId")
        public var taskId: String?
        @Named("totalIssueCount")
        public var totalIssueCount: Int32?
        public var updated: Atlassian.Jira.BulkOperationProgress.Updated?

        public init(
            created: Atlassian.Jira.BulkOperationProgress.Created? = nil,
            failedAccessibleIssues: [String: [String]]? = nil,
            invalidOrInaccessibleIssueCount: Int32? = nil,
            processedAccessibleIssues: [Int64]? = nil,
            progressPercent: Int64? = nil,
            started: Atlassian.Jira.BulkOperationProgress.Started? = nil,
            status: Atlassian.Jira.BulkOperationProgress.Status? = nil,
            submittedBy: Atlassian.Jira.User? = nil,
            taskId: String? = nil,
            totalIssueCount: Int32? = nil,
            updated: Atlassian.Jira.BulkOperationProgress.Updated? = nil
        ) {
            self.created = created
            self.failedAccessibleIssues = failedAccessibleIssues
            self.invalidOrInaccessibleIssueCount = invalidOrInaccessibleIssueCount
            self.processedAccessibleIssues = processedAccessibleIssues
            self.progressPercent = progressPercent
            self.started = started
            self.status = status
            self.submittedBy = submittedBy
            self.taskId = taskId
            self.totalIssueCount = totalIssueCount
            self.updated = updated
        }
    }
}

extension Atlassian.Jira.BulkOperationProgress.Created {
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

extension Atlassian.Jira.BulkOperationProgress.Started {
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

extension Atlassian.Jira.BulkOperationProgress.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENQUEUED": .enqueued
            case "RUNNING": .running
            case "COMPLETE": .complete
            case "FAILED": .failed
            case "CANCEL_REQUESTED": .cancelRequested
            case "CANCELLED": .cancelled
            case "DEAD": .dead
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enqueued: "ENQUEUED"
        case .running: "RUNNING"
        case .complete: "COMPLETE"
        case .failed: "FAILED"
        case .cancelRequested: "CANCEL_REQUESTED"
        case .cancelled: "CANCELLED"
        case .dead: "DEAD"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.BulkOperationProgress.Updated {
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

extension Atlassian.Jira.BulkOperationProgress {
    public enum Created: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Atlassian.Jira.BulkOperationProgress {
    public enum Started: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Atlassian.Jira.BulkOperationProgress {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enqueued
        case running
        case complete
        case failed
        case cancelRequested
        case cancelled
        case dead
        case other(String)
    }
}

extension Atlassian.Jira.BulkOperationProgress {
    public enum Updated: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case integer(Int64)
        case other(JSON)
    }
}
