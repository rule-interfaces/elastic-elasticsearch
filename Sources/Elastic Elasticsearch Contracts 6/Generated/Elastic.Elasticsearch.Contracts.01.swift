public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts6.Nodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RepositoriesMetering: RepositoriesMetering.Interface, Sendable {
        public protocol Interface {
            func delete(nodeId: String, maxArchiveVersion: Int64) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesClearRepositoriesMeteringArchiveResponseBase
            func get(nodeId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesGetRepositoriesMeteringInfoResponseBase
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.RepositoriesMetering: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Nodes.RepositoriesMetering.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_nodes"
        \.nodeId
        "_repositories_metering"
        \.maxArchiveVersion
    }
}

extension ElasticElasticsearchContracts6.Nodes.RepositoriesMetering.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_nodes/stats/{}", "_nodes/usage/{}")
        "_nodes"
        \.nodeId
        "_repositories_metering"
    }
}
