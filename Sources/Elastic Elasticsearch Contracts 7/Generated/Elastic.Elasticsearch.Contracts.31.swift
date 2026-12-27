public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Enroll {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Node: Node.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Enroll.Node.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Enroll.Node: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Enroll.Node.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/enroll/node"
    }
}

extension ElasticElasticsearchContracts7.Security.Enroll.Node {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Enroll.Node.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var httpCaKey: String
        public var httpCaCert: String
        public var transportCaCert: String
        public var transportKey: String
        public var transportCert: String
        public var nodesAddresses: [String]

        public init(httpCaKey: String, httpCaCert: String, transportCaCert: String, transportKey: String, transportCert: String, nodesAddresses: [String]) {
            self.httpCaKey = httpCaKey
            self.httpCaCert = httpCaCert
            self.transportCaCert = transportCaCert
            self.transportKey = transportKey
            self.transportCert = transportCert
            self.nodesAddresses = nodesAddresses
        }
    }
}
