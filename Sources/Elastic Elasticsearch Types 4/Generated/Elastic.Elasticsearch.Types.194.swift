public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPutTrainedModelTrainedModel: Hashable, Sendable, JSON.Coded {
        public var tree: Elastic.Elasticsearch.MlPutTrainedModelTrainedModelTree?
        public var treeNode: Elastic.Elasticsearch.MlPutTrainedModelTrainedModelTreeNode?
        public var ensemble: Elastic.Elasticsearch.MlPutTrainedModelEnsemble?

        public init(
            tree: Elastic.Elasticsearch.MlPutTrainedModelTrainedModelTree? = nil,
            treeNode: Elastic.Elasticsearch.MlPutTrainedModelTrainedModelTreeNode? = nil,
            ensemble: Elastic.Elasticsearch.MlPutTrainedModelEnsemble? = nil
        ) {
            self.tree = tree
            self.treeNode = treeNode
            self.ensemble = ensemble
        }
    }
}
