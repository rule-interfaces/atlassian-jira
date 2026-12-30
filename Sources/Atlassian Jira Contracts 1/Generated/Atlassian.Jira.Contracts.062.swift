public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1.Dashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var properties: AtlassianJiraContracts1.Dashboard.Items.Properties { get }
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Items: HTTP.Interface {}
