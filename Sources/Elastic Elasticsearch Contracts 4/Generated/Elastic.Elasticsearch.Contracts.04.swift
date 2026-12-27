public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts4.Inference {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegionPolicy: RegionPolicy.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceRegionPolicyDoc
            func replace(
                _ query: ElasticElasticsearchContracts4.Inference.RegionPolicy.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RegionPolicy.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceRegionPolicyDoc
            func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RegionPolicy: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Inference.RegionPolicy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_inference/_region_policy"
    }
}

extension ElasticElasticsearchContracts4.Inference.RegionPolicy.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_inference/_region_policy"
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RegionPolicy.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RegionPolicy.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.RegionPolicy.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_inference/_region_policy"
    }
}

extension ElasticElasticsearchContracts4.Inference.RegionPolicy {
    public enum Request {}
}

extension ElasticElasticsearchContracts4.Inference.RegionPolicy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RegionPolicy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var regionPolicy: Elastic.Elasticsearch.InferenceRegionPolicy

        public init(regionPolicy: Elastic.Elasticsearch.InferenceRegionPolicy) {
            self.regionPolicy = regionPolicy
        }
    }
}
