public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Info: Info.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Info.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Info: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.Info.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/info"
    }
}

extension ElasticElasticsearchContracts5.Ml.Info {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.Info.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var defaults: Elastic.Elasticsearch.MlInfoDefaults
        public var limits: Elastic.Elasticsearch.MlInfoLimits
        public var upgradeMode: Bool
        public var nativeCode: Elastic.Elasticsearch.MlInfoNativeCode

        public init(defaults: Elastic.Elasticsearch.MlInfoDefaults, limits: Elastic.Elasticsearch.MlInfoLimits, upgradeMode: Bool, nativeCode: Elastic.Elasticsearch.MlInfoNativeCode) {
            self.defaults = defaults
            self.limits = limits
            self.upgradeMode = upgradeMode
            self.nativeCode = nativeCode
        }
    }
}
