public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enroll: Enroll.Interface, Sendable {
        public protocol Interface {
            var kibana: ElasticElasticsearchContracts7.Security.Enroll.Kibana { get }
            var node: ElasticElasticsearchContracts7.Security.Enroll.Node { get }
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Enroll: HTTP.Interface {}
