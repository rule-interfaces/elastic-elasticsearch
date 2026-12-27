public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPutTrainedModelTrainedModelTreeNode: Hashable, Sendable, JSON.Coded {
        public var nodeIndex: Int64
        public var decisionType: String?
        public var defaultLeft: Bool?
        public var leafValue: Double?
        public var leftChild: Int64?
        public var rightChild: Int64?
        public var splitFeature: Int64?
        public var splitGain: Int64?
        public var threshold: Double?

        public init(
            nodeIndex: Int64,
            decisionType: String? = nil,
            defaultLeft: Bool? = nil,
            leafValue: Double? = nil,
            leftChild: Int64? = nil,
            rightChild: Int64? = nil,
            splitFeature: Int64? = nil,
            splitGain: Int64? = nil,
            threshold: Double? = nil
        ) {
            self.nodeIndex = nodeIndex
            self.decisionType = decisionType
            self.defaultLeft = defaultLeft
            self.leafValue = leafValue
            self.leftChild = leftChild
            self.rightChild = rightChild
            self.splitFeature = splitFeature
            self.splitGain = splitGain
            self.threshold = threshold
        }
    }
}
