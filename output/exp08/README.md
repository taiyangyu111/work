# 实验 08　PySpark 集群节点检查

叶翰洋　20244080109

这次用了两个 Worker，每个分配 1 个核心和 1 GiB 内存。在开发容器里运行 [检查代码](20244080109_叶翰洋_exp08.py)，连接 `spark://spark-master:7077`。

## 运行结果

第一次查询时，两个 Executor 都还没注册。等了 2 秒再查，有了 3 条记录，其中一条是 Driver。把另外两条记录的主机地址和 Master 页面上的 Worker 列表对照，刚好一台对应一个。

| Worker 地址 | 同一台主机上的 Executor | 状态 |
| --- | --- | --- |
| 172.28.0.3:33779 | 172.28.0.3:32851 | Active |
| 172.28.0.4:34843 | 172.28.0.4:43085 | Active |

Driver 的地址是 `spark-driver:40495`。Worker 和 Executor 是不同的进程，所以同一台主机上的两个端口也不同。[本次输出](result.txt)里保留了具体数值，重启集群后地址和端口可能变化。

## 现场运行

启动 Docker Desktop，确保本机 8080 端口空闲。Windows 下装好 Node.js 后，双击 `run.cmd`。等检查结束，打开 [Spark Master](http://127.0.0.1:8080/) 查看两台 Worker 的状态。看完后回到命令窗口按任意键关闭集群。

也可以在 VS Code 中单独打开 `exp08` 文件夹，使用 Dev Containers 的 **Reopen in Container**。选中容器里的 Python 3，点击脚本顶部的 **Run Cell**。

脚本最后会调用 `spark.stop()`。这时应用已结束，Master 页面上仍能看到两台 Worker，Executor 信息看本次运行的输出。
