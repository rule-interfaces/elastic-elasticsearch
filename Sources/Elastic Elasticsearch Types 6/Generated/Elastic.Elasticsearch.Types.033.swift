public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlInferenceConfigCreateContainer: Hashable, Sendable, JSON.Coded {
        public var regression: Elastic.Elasticsearch.MlRegressionInferenceOptions?
        public var classification: Elastic.Elasticsearch.MlClassificationInferenceOptions?
        public var textClassification: Elastic.Elasticsearch.MlTextClassificationInferenceOptions?
        public var zeroShotClassification: Elastic.Elasticsearch.MlZeroShotClassificationInferenceOptions?
        public var fillMask: Elastic.Elasticsearch.MlFillMaskInferenceOptions?
        public var learningToRank: Elastic.Elasticsearch.MlLearningToRankConfig?
        public var ner: Elastic.Elasticsearch.MlNerInferenceOptions?
        public var passThrough: Elastic.Elasticsearch.MlPassThroughInferenceOptions?
        public var textEmbedding: Elastic.Elasticsearch.MlTextEmbeddingInferenceOptions?
        public var textExpansion: Elastic.Elasticsearch.MlTextExpansionInferenceOptions?
        public var questionAnswering: Elastic.Elasticsearch.MlQuestionAnsweringInferenceOptions?

        @inline(never)
        public init(
            regression: Elastic.Elasticsearch.MlRegressionInferenceOptions? = nil,
            classification: Elastic.Elasticsearch.MlClassificationInferenceOptions? = nil,
            textClassification: Elastic.Elasticsearch.MlTextClassificationInferenceOptions? = nil,
            zeroShotClassification: Elastic.Elasticsearch.MlZeroShotClassificationInferenceOptions? = nil,
            fillMask: Elastic.Elasticsearch.MlFillMaskInferenceOptions? = nil,
            learningToRank: Elastic.Elasticsearch.MlLearningToRankConfig? = nil,
            ner: Elastic.Elasticsearch.MlNerInferenceOptions? = nil,
            passThrough: Elastic.Elasticsearch.MlPassThroughInferenceOptions? = nil,
            textEmbedding: Elastic.Elasticsearch.MlTextEmbeddingInferenceOptions? = nil,
            textExpansion: Elastic.Elasticsearch.MlTextExpansionInferenceOptions? = nil,
            questionAnswering: Elastic.Elasticsearch.MlQuestionAnsweringInferenceOptions? = nil
        ) {
            self.regression = regression
            self.classification = classification
            self.textClassification = textClassification
            self.zeroShotClassification = zeroShotClassification
            self.fillMask = fillMask
            self.learningToRank = learningToRank
            self.ner = ner
            self.passThrough = passThrough
            self.textEmbedding = textEmbedding
            self.textExpansion = textExpansion
            self.questionAnswering = questionAnswering
        }
    }
}
