import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("uploadLimit")
        public var uploadLimit: Int64?

        public init(enabled: Bool? = nil, uploadLimit: Int64? = nil) {
            self.enabled = enabled
            self.uploadLimit = uploadLimit
        }
    }
}
