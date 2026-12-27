public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts8.Transform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NodeStats: NodeStats.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.TransformGetNodeStatsTransformNodeFullStats
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.NodeStats: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Transform.NodeStats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_transform/_node_stats"
    }
}
