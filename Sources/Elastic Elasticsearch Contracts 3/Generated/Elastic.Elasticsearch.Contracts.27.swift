public import Elastic_Elasticsearch_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Downsample: Downsample.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                index: String,
                targetIndex: String,
                _ request: ElasticElasticsearchContracts3.Downsample.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts3.Downsample: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Downsample.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "_create_from/{}/{}",
            "_delete_by_query/{}/_rethrottle",
            "_inference/{}/{}",
            "_ingest/{}/_simulate",
            "_nodes/{}/reload_secure_settings",
            "_query_rules/{}/_test",
            "_reindex/{}/_cancel",
            "_reindex/{}/_rethrottle",
            "_scripts/{}/{}",
            "_snapshot/{}/_analyze",
            "_snapshot/{}/_cleanup",
            "_snapshot/{}/_verify",
            "_snapshot/{}/_verify_integrity",
            "_snapshot/{}/{}",
            "_streams/{}/_disable",
            "_streams/{}/_enable",
            "_tasks/{}/_cancel",
            "_transform/{}/_preview",
            "_transform/{}/_reset",
            "_transform/{}/_schedule_now",
            "_transform/{}/_start",
            "_transform/{}/_stop",
            "_transform/{}/_update",
            "_update_by_query/{}/_rethrottle"
        )
        \.index
        "_downsample"
        \.targetIndex
        HTTP.Body.json(ElasticElasticsearchContracts3.Downsample.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts3.Downsample {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.Downsample.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var fixedInterval: String
        public var samplingMethod: ElasticElasticsearchContracts3.Downsample.RequestValues.CallAsFunction.SamplingMethod?

        public init(fixedInterval: String, samplingMethod: ElasticElasticsearchContracts3.Downsample.RequestValues.CallAsFunction.SamplingMethod? = nil) {
            self.fixedInterval = fixedInterval
            self.samplingMethod = samplingMethod
        }
    }
}

extension ElasticElasticsearchContracts3.Downsample.RequestValues.CallAsFunction.SamplingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aggregate": .aggregate
            case "last_value": .lastValue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aggregate: "aggregate"
        case .lastValue: "last_value"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts3.Downsample.RequestValues.CallAsFunction {
    public enum SamplingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aggregate
        case lastValue
        case other(String)
    }
}
