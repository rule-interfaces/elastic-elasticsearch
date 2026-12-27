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

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forecast: Forecast.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.Reply.CallAsFunction
            func delete(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.DeleteJobIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                jobId: String,
                forecastId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.DeleteJobIdForecastIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "_forecast"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.DeleteJobIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/anomaly_detectors"
        \.jobId
        "_forecast"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.DeleteJobIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.DeleteJobIdForecastId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/anomaly_detectors"
        \.jobId
        "_forecast"
        \.forecastId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.DeleteJobIdForecastIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var duration: String?
        public var expiresIn: String?
        public var maxModelMemory: String?

        public init(duration: String? = nil, expiresIn: String? = nil, maxModelMemory: String? = nil) {
            self.duration = duration
            self.expiresIn = expiresIn
            self.maxModelMemory = maxModelMemory
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var duration: Elastic.Elasticsearch.Duration?
        public var expiresIn: Elastic.Elasticsearch.Duration?
        public var maxModelMemory: String?

        public init(duration: Elastic.Elasticsearch.Duration? = nil, expiresIn: Elastic.Elasticsearch.Duration? = nil, maxModelMemory: String? = nil) {
            self.duration = duration
            self.expiresIn = expiresIn
            self.maxModelMemory = maxModelMemory
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteJobIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoForecasts: Bool?
        public var timeout: String?

        public init(allowNoForecasts: Bool? = nil, timeout: String? = nil) {
            self.allowNoForecasts = allowNoForecasts
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteJobIdForecastIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoForecasts: Bool?
        public var timeout: String?

        public init(allowNoForecasts: Bool? = nil, timeout: String? = nil) {
            self.allowNoForecasts = allowNoForecasts
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var forecastId: String

        public init(acknowledged: Bool, forecastId: String) {
            self.acknowledged = acknowledged
            self.forecastId = forecastId
        }
    }
}
