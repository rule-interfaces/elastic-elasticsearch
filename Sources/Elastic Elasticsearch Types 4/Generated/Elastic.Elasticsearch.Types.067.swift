public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlInferenceConfigUpdateContainer: Hashable, Sendable, JSON.Coded {
        public var regression: Elastic.Elasticsearch.MlRegressionInferenceOptions?
        public var classification: Elastic.Elasticsearch.MlClassificationInferenceOptions?
        public var textClassification: Elastic.Elasticsearch.MlTextClassificationInferenceUpdateOptions?
        public var zeroShotClassification: Elastic.Elasticsearch.MlZeroShotClassificationInferenceUpdateOptions?
        public var fillMask: Elastic.Elasticsearch.MlFillMaskInferenceUpdateOptions?
        public var ner: Elastic.Elasticsearch.MlNerInferenceUpdateOptions?
        public var passThrough: Elastic.Elasticsearch.MlPassThroughInferenceUpdateOptions?
        public var textEmbedding: Elastic.Elasticsearch.MlTextEmbeddingInferenceUpdateOptions?
        public var textExpansion: Elastic.Elasticsearch.MlTextExpansionInferenceUpdateOptions?
        public var questionAnswering: Elastic.Elasticsearch.MlQuestionAnsweringInferenceUpdateOptions?

        public init(
            regression: Elastic.Elasticsearch.MlRegressionInferenceOptions? = nil,
            classification: Elastic.Elasticsearch.MlClassificationInferenceOptions? = nil,
            textClassification: Elastic.Elasticsearch.MlTextClassificationInferenceUpdateOptions? = nil,
            zeroShotClassification: Elastic.Elasticsearch.MlZeroShotClassificationInferenceUpdateOptions? = nil,
            fillMask: Elastic.Elasticsearch.MlFillMaskInferenceUpdateOptions? = nil,
            ner: Elastic.Elasticsearch.MlNerInferenceUpdateOptions? = nil,
            passThrough: Elastic.Elasticsearch.MlPassThroughInferenceUpdateOptions? = nil,
            textEmbedding: Elastic.Elasticsearch.MlTextEmbeddingInferenceUpdateOptions? = nil,
            textExpansion: Elastic.Elasticsearch.MlTextExpansionInferenceUpdateOptions? = nil,
            questionAnswering: Elastic.Elasticsearch.MlQuestionAnsweringInferenceUpdateOptions? = nil
        ) {
            self.regression = regression
            self.classification = classification
            self.textClassification = textClassification
            self.zeroShotClassification = zeroShotClassification
            self.fillMask = fillMask
            self.ner = ner
            self.passThrough = passThrough
            self.textEmbedding = textEmbedding
            self.textExpansion = textExpansion
            self.questionAnswering = questionAnswering
        }
    }
}
