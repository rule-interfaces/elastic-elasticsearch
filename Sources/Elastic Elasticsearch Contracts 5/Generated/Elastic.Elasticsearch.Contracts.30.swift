public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.GetRequest
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply.GetRequest
            func callAsFunction(
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.CallAsFunctionRequest
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply.CallAsFunctionRequest
            func get(
                id: String,
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.GetId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply.GetId
            func callAsFunction(
                id: String,
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.CallAsFunctionId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply.CallAsFunctionId
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.GetRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/data_frame/analytics/_preview"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.GetRequest.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Request: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/data_frame/analytics/_preview"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.CallAsFunctionRequest.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/data_frame/analytics"
        \.id
        "_preview"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.GetId.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Id: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/data_frame/analytics"
        \.id
        "_preview"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.CallAsFunctionId.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRequest: Hashable, Sendable, JSON.Coded {
        public var config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig?

        @inline(never)
        public init(config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig? = nil) {
            self.config = config
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionRequest: Hashable, Sendable, JSON.Coded {
        public var config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig?

        @inline(never)
        public init(config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig? = nil) {
            self.config = config
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig?

        @inline(never)
        public init(config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig? = nil) {
            self.config = config
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionId: Hashable, Sendable, JSON.Coded {
        public var config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig?

        @inline(never)
        public init(config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig? = nil) {
            self.config = config
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRequest: Hashable, Sendable, JSON.Coded {
        public var featureValues: [[String: String]]

        public init(featureValues: [[String: String]]) {
            self.featureValues = featureValues
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionRequest: Hashable, Sendable, JSON.Coded {
        public var featureValues: [[String: String]]

        public init(featureValues: [[String: String]]) {
            self.featureValues = featureValues
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var featureValues: [[String: String]]

        public init(featureValues: [[String: String]]) {
            self.featureValues = featureValues
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionId: Hashable, Sendable, JSON.Coded {
        public var featureValues: [[String: String]]

        public init(featureValues: [[String: String]]) {
            self.featureValues = featureValues
        }
    }
}
