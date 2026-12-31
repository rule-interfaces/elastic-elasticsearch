public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts5.Ml.Datafeeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func list(
                datafeedId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListDatafeedIdQuery,
                _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListDatafeedId
            ) async throws(Elastic.Elasticsearch.Failure) -> [JSON]
            func callAsFunction(
                datafeedId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionDatafeedIdQuery,
                _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionDatafeedId
            ) async throws(Elastic.Elasticsearch.Failure) -> [JSON]
            func list(
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListQuery2,
                _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [JSON]
            func callAsFunction(
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [JSON]
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.ListDatafeedId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/datafeeds"
        \.datafeedId
        "_preview"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListDatafeedIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListDatafeedId.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.DatafeedId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/datafeeds"
        \.datafeedId
        "_preview"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionDatafeedIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionDatafeedId.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/datafeeds/_preview"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/datafeeds/_preview"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListDatafeedIdQuery: Hashable, Sendable, Form.Coded {
        public var start: Elastic.Elasticsearch.DateTimeForm?
        public var end: Elastic.Elasticsearch.DateTimeForm?

        public init(start: Elastic.Elasticsearch.DateTimeForm? = nil, end: Elastic.Elasticsearch.DateTimeForm? = nil) {
            self.start = start
            self.end = end
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDatafeedId: Hashable, Sendable, JSON.Coded {
        public var datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig?
        public var jobConfig: Elastic.Elasticsearch.MlJobConfig?

        @inline(never)
        public init(datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig? = nil, jobConfig: Elastic.Elasticsearch.MlJobConfig? = nil) {
            self.datafeedConfig = datafeedConfig
            self.jobConfig = jobConfig
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionDatafeedIdQuery: Hashable, Sendable, Form.Coded {
        public var start: Elastic.Elasticsearch.DateTimeForm?
        public var end: Elastic.Elasticsearch.DateTimeForm?

        public init(start: Elastic.Elasticsearch.DateTimeForm? = nil, end: Elastic.Elasticsearch.DateTimeForm? = nil) {
            self.start = start
            self.end = end
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionDatafeedId: Hashable, Sendable, JSON.Coded {
        public var datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig?
        public var jobConfig: Elastic.Elasticsearch.MlJobConfig?

        @inline(never)
        public init(datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig? = nil, jobConfig: Elastic.Elasticsearch.MlJobConfig? = nil) {
            self.datafeedConfig = datafeedConfig
            self.jobConfig = jobConfig
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery2: Hashable, Sendable, Form.Coded {
        public var start: Elastic.Elasticsearch.DateTimeForm?
        public var end: Elastic.Elasticsearch.DateTimeForm?

        public init(start: Elastic.Elasticsearch.DateTimeForm? = nil, end: Elastic.Elasticsearch.DateTimeForm? = nil) {
            self.start = start
            self.end = end
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListQuery: Hashable, Sendable, JSON.Coded {
        public var datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig?
        public var jobConfig: Elastic.Elasticsearch.MlJobConfig?

        @inline(never)
        public init(datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig? = nil, jobConfig: Elastic.Elasticsearch.MlJobConfig? = nil) {
            self.datafeedConfig = datafeedConfig
            self.jobConfig = jobConfig
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var start: Elastic.Elasticsearch.DateTimeForm?
        public var end: Elastic.Elasticsearch.DateTimeForm?

        public init(start: Elastic.Elasticsearch.DateTimeForm? = nil, end: Elastic.Elasticsearch.DateTimeForm? = nil) {
            self.start = start
            self.end = end
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig?
        public var jobConfig: Elastic.Elasticsearch.MlJobConfig?

        @inline(never)
        public init(datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig? = nil, jobConfig: Elastic.Elasticsearch.MlJobConfig? = nil) {
            self.datafeedConfig = datafeedConfig
            self.jobConfig = jobConfig
        }
    }
}
