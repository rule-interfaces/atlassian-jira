#if HTTPClient
    public import Atlassian_Jira
    public import Email
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_6750
    import IETF_RFC_7617
    public import IETF_RFC_9110

    extension Atlassian.Jira {
        public static func client(
            at place: Atlassian.Jira.Place,
            email: Email.Address,
            token: Atlassian.Jira.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let basic: IETF.RFC.`7617`.Basic
            do throws(IETF.RFC.`7617`.Basic.Error) {
                basic = try IETF.RFC.`7617`.Basic(userID: email.address, password: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.placed(at: place).basic(basic)
        }

        public static func client(
            at place: Atlassian.Jira.Place,
            token: Atlassian.Jira.Access.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.placed(at: place).bearer(bearer)
        }
    }
#endif
