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

extension ElasticElasticsearchContracts2.Features {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts2.Features.Reset.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Features.Reset.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts2.Features.Reset: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Features.Reset.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_features/_reset"
        HTTP.Query.form(ElasticElasticsearchContracts2.Features.Reset.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Features.Reset {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Features.Reset.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Features.Reset {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Features.Reset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var features: [Elastic.Elasticsearch.FeaturesFeature]

        public init(features: [Elastic.Elasticsearch.FeaturesFeature]) {
            self.features = features
        }
    }
}
