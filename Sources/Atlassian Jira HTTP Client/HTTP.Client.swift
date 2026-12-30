#if HTTPClient
    import Atlassian_Jira
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110

    extension HTTP.Client {
        func placed(at place: Atlassian.Jira.Place) throws(IETF.RFC.`9110`.Field.Error) -> Self {
            let address = place.address
            let origin: IETF.RFC.`3986`.URI
            do throws(IETF.RFC.`3986`.Error) {
                origin = try IETF.RFC.`3986`.URI(address)
            } catch {
                throw .invalidFieldValue(value: address, reason: error.description)
            }
            return self.origin(origin)
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "X-Atlassian-Token"), value: .init(unchecked: "no-check")))
                .prepared { request throws(HTTP.Client.Error) in
                    guard case .origin = request.target, let reference = request.target.reference else { return request }
                    var request = request
                    do throws(IETF.RFC.`3986`.Error) {
                        request.target = .resource(try IETF.RFC.`3986`.URI(address + reference))
                    } catch {
                        throw .malformed
                    }
                    return request
                }
        }
    }
#endif
