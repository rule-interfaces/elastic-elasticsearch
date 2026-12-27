public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlHyperparameters: Hashable, Sendable, JSON.Coded {
        public var alpha: Double?
        public var lambda: Double?
        public var gamma: Double?
        public var eta: Double?
        public var etaGrowthRatePerTree: Double?
        public var featureBagFraction: Double?
        public var downsampleFactor: Double?
        public var maxAttemptsToAddTree: Int64?
        public var maxOptimizationRoundsPerHyperparameter: Int64?
        public var maxTrees: Int64?
        public var numFolds: Int64?
        public var numSplitsPerFeature: Int64?
        public var softTreeDepthLimit: Int64?
        public var softTreeDepthTolerance: Double?

        public init(
            alpha: Double? = nil,
            lambda: Double? = nil,
            gamma: Double? = nil,
            eta: Double? = nil,
            etaGrowthRatePerTree: Double? = nil,
            featureBagFraction: Double? = nil,
            downsampleFactor: Double? = nil,
            maxAttemptsToAddTree: Int64? = nil,
            maxOptimizationRoundsPerHyperparameter: Int64? = nil,
            maxTrees: Int64? = nil,
            numFolds: Int64? = nil,
            numSplitsPerFeature: Int64? = nil,
            softTreeDepthLimit: Int64? = nil,
            softTreeDepthTolerance: Double? = nil
        ) {
            self.alpha = alpha
            self.lambda = lambda
            self.gamma = gamma
            self.eta = eta
            self.etaGrowthRatePerTree = etaGrowthRatePerTree
            self.featureBagFraction = featureBagFraction
            self.downsampleFactor = downsampleFactor
            self.maxAttemptsToAddTree = maxAttemptsToAddTree
            self.maxOptimizationRoundsPerHyperparameter = maxOptimizationRoundsPerHyperparameter
            self.maxTrees = maxTrees
            self.numFolds = numFolds
            self.numSplitsPerFeature = numSplitsPerFeature
            self.softTreeDepthLimit = softTreeDepthLimit
            self.softTreeDepthTolerance = softTreeDepthTolerance
        }
    }
}
