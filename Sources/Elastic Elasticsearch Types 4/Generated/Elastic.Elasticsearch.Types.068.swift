public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlInferenceResponseResult: Hashable, Sendable, JSON.Coded {
        public var entities: [Elastic.Elasticsearch.MlTrainedModelEntities]?
        public var isTruncated: Bool?
        public var predictedValue: Elastic.Elasticsearch.MlInferenceResponseResult.PredictedValue?
        public var predictedValueSequence: String?
        public var predictionProbability: Double?
        public var predictionScore: Double?
        public var topClasses: [Elastic.Elasticsearch.MlTopClassEntry]?
        public var warning: String?
        public var featureImportance: [Elastic.Elasticsearch.MlTrainedModelInferenceFeatureImportance]?

        public init(
            entities: [Elastic.Elasticsearch.MlTrainedModelEntities]? = nil,
            isTruncated: Bool? = nil,
            predictedValue: Elastic.Elasticsearch.MlInferenceResponseResult.PredictedValue? = nil,
            predictedValueSequence: String? = nil,
            predictionProbability: Double? = nil,
            predictionScore: Double? = nil,
            topClasses: [Elastic.Elasticsearch.MlTopClassEntry]? = nil,
            warning: String? = nil,
            featureImportance: [Elastic.Elasticsearch.MlTrainedModelInferenceFeatureImportance]? = nil
        ) {
            self.entities = entities
            self.isTruncated = isTruncated
            self.predictedValue = predictedValue
            self.predictedValueSequence = predictedValueSequence
            self.predictionProbability = predictionProbability
            self.predictionScore = predictionScore
            self.topClasses = topClasses
            self.warning = warning
            self.featureImportance = featureImportance
        }
    }
}

extension Elastic.Elasticsearch.MlInferenceResponseResult.PredictedValue {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber || json.isString || json.isBool || json.isArray { return .any(try Elastic.Elasticsearch.MlPredictedValue.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.MlPredictedValue.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.MlPredictedValue.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.MlPredictedValue.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.MlInferenceResponseResult {
    public enum PredictedValue: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.MlPredictedValue)
        indirect case list([Elastic.Elasticsearch.MlPredictedValue])
        case other(JSON)
    }
}
