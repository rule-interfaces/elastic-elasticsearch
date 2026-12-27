public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            var reset: ElasticElasticsearchContracts2.Features.Reset { get }
            func get(_ query: ElasticElasticsearchContracts2.Features.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Features.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts2.Features: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Features.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_features"
        HTTP.Query.form(ElasticElasticsearchContracts2.Features.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Features {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Features.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Features {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Features.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var features: [Elastic.Elasticsearch.FeaturesFeature]

        public init(features: [Elastic.Elasticsearch.FeaturesFeature]) {
            self.features = features
        }
    }
}
