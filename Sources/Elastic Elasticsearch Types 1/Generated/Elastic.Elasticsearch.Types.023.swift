import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatMlDataFrameAnalyticsDataFrameAnalyticsRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var createTime: String?
        public var version: String?
        public var sourceIndex: String?
        public var destIndex: String?
        public var description: String?
        public var modelMemoryLimit: String?
        public var state: String?
        public var failureReason: String?
        public var progress: String?
        public var assignmentExplanation: String?
        @Named("node.id")
        public var nodeId: String?
        @Named("node.name")
        public var nodeName: String?
        @Named("node.ephemeral_id")
        public var nodeEphemeralId: String?
        @Named("node.address")
        public var nodeAddress: String?

        public init(
            id: String? = nil,
            type: String? = nil,
            createTime: String? = nil,
            version: String? = nil,
            sourceIndex: String? = nil,
            destIndex: String? = nil,
            description: String? = nil,
            modelMemoryLimit: String? = nil,
            state: String? = nil,
            failureReason: String? = nil,
            progress: String? = nil,
            assignmentExplanation: String? = nil,
            nodeId: String? = nil,
            nodeName: String? = nil,
            nodeEphemeralId: String? = nil,
            nodeAddress: String? = nil
        ) {
            self.id = id
            self.type = type
            self.createTime = createTime
            self.version = version
            self.sourceIndex = sourceIndex
            self.destIndex = destIndex
            self.description = description
            self.modelMemoryLimit = modelMemoryLimit
            self.state = state
            self.failureReason = failureReason
            self.progress = progress
            self.assignmentExplanation = assignmentExplanation
            self.nodeId = nodeId
            self.nodeName = nodeName
            self.nodeEphemeralId = nodeEphemeralId
            self.nodeAddress = nodeAddress
        }
    }
}
