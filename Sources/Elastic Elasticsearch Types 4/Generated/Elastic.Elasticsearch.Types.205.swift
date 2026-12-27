public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalysisClassification: Hashable, Sendable, JSON.Coded {
        public var dependentVariable: String
        public var alpha: Double?
        public var downsampleFactor: Double?
        public var earlyStoppingEnabled: Bool?
        public var eta: Double?
        public var etaGrowthRatePerTree: Double?
        public var featureBagFraction: Double?
        public var featureProcessors: [Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessor]?
        public var gamma: Double?
        public var lambda: Double?
        public var maxOptimizationRoundsPerHyperparameter: Int64?
        public var maxTrees: Int64?
        public var numTopFeatureImportanceValues: Int64?
        public var predictionFieldName: String?
        public var randomizeSeed: Double?
        public var softTreeDepthLimit: Int64?
        public var softTreeDepthTolerance: Double?
        public var trainingPercent: Elastic.Elasticsearch.Percentage?
        public var classAssignmentObjective: String?
        public var numTopClasses: Int64?

        public init(
            dependentVariable: String,
            alpha: Double? = nil,
            downsampleFactor: Double? = nil,
            earlyStoppingEnabled: Bool? = nil,
            eta: Double? = nil,
            etaGrowthRatePerTree: Double? = nil,
            featureBagFraction: Double? = nil,
            featureProcessors: [Elastic.Elasticsearch.MlDataframeAnalysisFeatureProcessor]? = nil,
            gamma: Double? = nil,
            lambda: Double? = nil,
            maxOptimizationRoundsPerHyperparameter: Int64? = nil,
            maxTrees: Int64? = nil,
            numTopFeatureImportanceValues: Int64? = nil,
            predictionFieldName: String? = nil,
            randomizeSeed: Double? = nil,
            softTreeDepthLimit: Int64? = nil,
            softTreeDepthTolerance: Double? = nil,
            trainingPercent: Elastic.Elasticsearch.Percentage? = nil,
            classAssignmentObjective: String? = nil,
            numTopClasses: Int64? = nil
        ) {
            self.dependentVariable = dependentVariable
            self.alpha = alpha
            self.downsampleFactor = downsampleFactor
            self.earlyStoppingEnabled = earlyStoppingEnabled
            self.eta = eta
            self.etaGrowthRatePerTree = etaGrowthRatePerTree
            self.featureBagFraction = featureBagFraction
            self.featureProcessors = featureProcessors
            self.gamma = gamma
            self.lambda = lambda
            self.maxOptimizationRoundsPerHyperparameter = maxOptimizationRoundsPerHyperparameter
            self.maxTrees = maxTrees
            self.numTopFeatureImportanceValues = numTopFeatureImportanceValues
            self.predictionFieldName = predictionFieldName
            self.randomizeSeed = randomizeSeed
            self.softTreeDepthLimit = softTreeDepthLimit
            self.softTreeDepthTolerance = softTreeDepthTolerance
            self.trainingPercent = trainingPercent
            self.classAssignmentObjective = classAssignmentObjective
            self.numTopClasses = numTopClasses
        }
    }
}
