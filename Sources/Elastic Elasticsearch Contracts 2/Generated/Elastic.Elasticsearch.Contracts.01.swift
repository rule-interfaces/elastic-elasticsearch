public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts2.Remote {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Info: Info.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteInfo]
        }
    }
}

extension ElasticElasticsearchContracts2.Remote.Info: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Remote.Info.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_remote/info"
    }
}
