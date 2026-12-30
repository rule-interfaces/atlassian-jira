public import Atlassian_Jira_Types_1
public import IETF_RFC_9110

extension Atlassian.Jira {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, messages: [String], fields: [String: String])
        case unreachable
        case unreadable
    }
}
