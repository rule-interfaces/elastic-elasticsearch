public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts1.Cat.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrainedModels: TrainedModels.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlTrainedModelsTrainedModelsRecord]
            func list(
                modelId: String,
                _ query: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlTrainedModelsTrainedModelsRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/ml/trained_models"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.ListModelId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/ml/trained_models"
        \.modelId
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var h: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm?
        public var s: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm?
        public var from: Int64?
        public var size: Int64?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery.Time?

        public init(
            allowNoMatch: Bool? = nil,
            h: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm? = nil,
            s: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm? = nil,
            from: Int64? = nil,
            size: Int64? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery.Time? = nil
        ) {
            self.allowNoMatch = allowNoMatch
            self.h = h
            self.s = s
            self.from = from
            self.size = size
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListModelIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var h: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm?
        public var s: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm?
        public var from: Int64?
        public var size: Int64?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery.Time?

        public init(
            allowNoMatch: Bool? = nil,
            h: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm? = nil,
            s: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm? = nil,
            from: Int64? = nil,
            size: Int64? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery.Time? = nil
        ) {
            self.allowNoMatch = allowNoMatch
            self.h = h
            self.s = s
            self.from = from
            self.size = size
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery {
    public enum Time: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nanos
        case micros
        case ms
        case s
        case m
        case h
        case d
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery {
    public enum Time: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nanos
        case micros
        case ms
        case s
        case m
        case h
        case d
    }
}
