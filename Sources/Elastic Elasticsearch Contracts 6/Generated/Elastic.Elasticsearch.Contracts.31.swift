public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts6.Rollup {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Data: Data.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.RollupGetRollupCapsRollupCapabilities]
            func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.RollupGetRollupCapsRollupCapabilities]
            func get(index: String) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.RollupGetRollupIndexCapsIndexCapabilities]
        }
    }
}

extension ElasticElasticsearchContracts6.Rollup.Data: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Rollup.Data.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_rollup/data"
        \.id
    }
}

extension ElasticElasticsearchContracts6.Rollup.Data.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_rollup/data"
    }
}

extension ElasticElasticsearchContracts6.Rollup.Data.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_rollup/data"
    }
}
