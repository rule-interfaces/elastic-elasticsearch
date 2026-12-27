public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPutTrainedModelTrainedModelTree: Hashable, Sendable, JSON.Coded {
        public var featureNames: [String]
        public var treeStructure: [Elastic.Elasticsearch.MlPutTrainedModelTrainedModelTreeNode]
        public var classificationLabels: [String]?
        public var targetType: String?

        public init(featureNames: [String], treeStructure: [Elastic.Elasticsearch.MlPutTrainedModelTrainedModelTreeNode], classificationLabels: [String]? = nil, targetType: String? = nil) {
            self.featureNames = featureNames
            self.treeStructure = treeStructure
            self.classificationLabels = classificationLabels
            self.targetType = targetType
        }
    }
}
