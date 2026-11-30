Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043899;
	b=OGEqXyxsb96/JWkg16FfZMD/ZAR/YnLt4v3hg0fs5poPnMf5kDMShAsiUy2KjivCxGkz
	 0GiE9n2DDrpryyXt80I9CNZfhamND2Gu6ZsjBPj77O1gTWPetu9y4nZwdzK04F0+YY+Xx
	 vAkFm4NR4zAVWtopZY2YiPKzytPjHxyKd4Fg2S9avE+xwtPTB7UMvVDC7UXDKexvXmre4
	 UzEdVJ44k5Hzv+dXMr47XiKUq+M7k7FVNL3+/PRGAwMmBqopORlvoA+VUPbooQ4cn5+sv
	 BUMH0w+fXXQ2rwSnJQ2JvuXU1FKz4s5BTxCUnW/j/M1m5ZNQlJ7EIFjfWwTQk7TFI5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043899;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PyaaP25FVys55EQQ5uN/539pOwcopBwzEAXwZOOtXwQ=;
	b=fjfXKgtKzxUFakljJA8P7ToA3CmbCCtv2Bb/TYHpbQd+KzVMgDhkQ8wAqdDKuxxAD6nX
	 SB0IWGa8v/VmOrQsaqcSaWhh8RApdwyb9AQwdBG3PogoaxFYDu4zbOfGe1crSDYTwqiJr
	 illxuSUyROFxIzht2vSq1T7OCGhTTqq2nNad7pN0GDSlD7+QxCtc4Mo/zgU8efYCu6kki
	 bbs0DRVgmYQH3O7c00/kuJa/slv71R1MDt51Bv9EAVFrDGiWG/KBQyf68jw8xDK5EQBjr
	 AkdYkLvNLwmSWqg4xD3R5Wlo3eEuzyn+lTc5nPMQ8LTDnIEWc6gZL8yXif+y+y/bsHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GSshBkGr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.54
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012054.outbound.protection.outlook.com [52.101.53.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B649D606A32A
	for <bridge@lists.linux.dev>; Mon, 30 Nov 2026 13:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B649D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GSshBkGr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YvTGh4miyfe9oaloD81kGfeJDBZs+OahV+G1Y5/rShS7YNPM+aALE/RO7NbHI1457mMsxdO0EEgm1AV/+mZ6DMa77bwxmrjlmUjqoOq0Xv8LkfgaeE8XhK2CP+Jc5eTEFYgwUzqVoMNqQGHZm6FNSY7aEaiW7XtVgLq2BAtKHIwW4uC4MpS4Bm2rRXkvFWnkuVApf9/0U/uJo5BRjQCg0PtL+LI4ExxCpyEeErfLmtrz1VyjCLRi2aSmBuCJr8B4L0TdHMKUY9yW/qTWANsd5tQp3G1o1ZfPcgRvFBdwlaaCBhUGZTBxlECQOzBqToHeG1Y79F2yl/clM3noYCbIAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PyaaP25FVys55EQQ5uN/539pOwcopBwzEAXwZOOtXwQ=;
 b=a2Y4PY6a2lJcLyt7FdKElaUlvAbvsULEE/qZBM5e/pSlrKrQCSVqh/PQ4Tqzk8S9LTey/wTXHbU0x9lZ2Uengj6d+6IVGYSgd6ak0dn4bIf9KDh0zrwogoDKCG1UWZsnw22EAkihMG14AtDUD/Tq5GsKYt3EGKkxDxmv+XtOcuHyyGNQIzaLxescv7efqChvT7u6vwqqbU6fQcrhKpfxRB7Enfx98GYpzGsD8UBhaQu3yg9mzrQAUmoCaGR9FaY3sGRZclcFmuRgdY1QTKH6IDXYFZXXME9EO1D9O/LW6q7U60hFFljG4d5jyrbMBox0IHg4dAbbb2djW1XIKvmvcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PyaaP25FVys55EQQ5uN/539pOwcopBwzEAXwZOOtXwQ=;
 b=GSshBkGrwCuT0C+Q493H9MBqWjSNclOvi9nFNSvoIH7u6OHHAv5tmwl+V/j80GIwky1Y9kj5asZuPDWIElf9iCwlc+KcFe8zQDST5SqMEG/P8IXMga2kiEdkgmaLm/+ZTQkcLSTQwMJlAcKqM+ADpedCMr+jt2IX8isUaf2TytJ1wd58l9Ab6SQQWHzI4EfjMnmC4wAzwdusOvW0HyZ7k9gDxLEPflzqVOj9PCEajfsI+tNf3Itw57Cf4f7jopvdSnsk6oJwnaYE4SB4x3bgTO1NGggXdmB2/M1t+dH8cZ6Z48zIhD1l4+13MCo7UnjqzWtlIG8yJkh24tBxS44Bdg==
Received: from BY5PR04CA0005.namprd04.prod.outlook.com (2603:10b6:a03:1d0::15)
 by IA1PR12MB9522.namprd12.prod.outlook.com (2603:10b6:208:594::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 13:04:51 +0000
Received: from SJ1PEPF00002323.namprd03.prod.outlook.com
 (2603:10b6:a03:1d0:cafe::72) by BY5PR04CA0005.outlook.office365.com
 (2603:10b6:a03:1d0::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:04:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002323.mail.protection.outlook.com (10.167.242.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:04:51 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:04:30 -0800
Received: from tuxedo.docsis.vodafone.cz (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:04:23 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>
Subject: [PATCH net-next v2 03/13] net: Pass portid to ndo_fdb_get through the structure
Date: Mon, 30 Nov 2026 14:03:19 +0100
Message-ID: <8a60d456d96fbb5735a716ee865ffbf6bc140559.1796041491.git.petrm@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796041491.git.petrm@nvidia.com>
References: <cover.1796041491.git.petrm@nvidia.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002323:EE_|IA1PR12MB9522:EE_
X-MS-Office365-Filtering-Correlation-Id: 30712b9c-1e0e-4d5a-310b-08df4ee28552
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|6133799003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	rEuleQ85wXVn3r/kCjYFsEQFVrPDwXq94cY6Ac40wHx14qx6CEGOfvTzNvkkN+v1hH/RxReOJ1kUxwka0ksK9/J4+y6oIBSIoyL6LPy7ge0NNF+nHiCDxCYkz4EDWr8ws+NB29bMNi5WGbnM+RZSXiRYLrlwMzsYMctYi/EI2XuAqSUUg6eDYYmkLUZovLCH2aOxmawKV+4Nr7VX04faHQ/MAobvVNSWGrhkkWa1JUfuxoFqn0V6SVmKWVFNkoHhI21sGeg8jVMl47pzqBxaZxICLj+vtuXpCGv3bB6Bl3P8raB7hQhPHZcJyf00wXgc8xAoq2gRgxDAzPnw2tkQvPxVge0imARkutrAQBPwzEO0fQnk5M/rr8wg4/IdNMmhZxWQaRfL9EyE3XHhLQ89ICpiIU5+0ZwNbebhsZBL4Ihuavwkp4rwAw2ZoVGp6f8GEn8jlEvHs4Akpi25etwZ7td7h9tlne0C2Bf7M23vF5Pe9rxcoTr7WZGMg12gCbfhh9qya/y5fWbPOTtzFX+pHTIXi/HJzQAxsKdJterfFF0iziHfvbf2qXe5g534qmR7
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(6133799003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Hhv4X+Tol7JXYGVIuwK/WNIAql/eeHJ+gXHwT2QWF279oTPNN9NZ21BThHxt0bW2/lGFmRwVvcr8htig447AEQwdym6w82mE1kv8/rZrTQ4KvbwTSG8VgSu1caYr6b8iiB0POSk8HnuAU95zaDwfjUKNu4lL6Kppl2xqFhhOjOB1NK5SdvPs/Ukq8L+yLMrttEDv5RDprkAHvTPyQJ8d4Cpgha8EX9pqS270vtZE3ig9jgDgm+xbICWaMFPw3KA+roUvDe1LWhnS3mqP6fg6VOSUeTJONtU74Cm8k/ZpTCcnPD2GFDf8O0RS91TC4R+jQDNLuLEGtZ3pNNftz3Bq3SDlqz3GGm1JTpS96SAgRHKmX8iPVZEwaJ9WzVzW1WNSZRcB9K8JS5ZU+F42bTrZqz0U3w407ig4+PyEYNaHUcQv+Vz4o8SkvtjaEREGMrTH
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:04:51.5974
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 30712b9c-1e0e-4d5a-310b-08df4ee28552
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002323.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9522

So far, portid was passed as a separate argument to ndo_fdb_get. In
order to get the portid parameter to ndo_fdb_add and _del, we'll be
adding it to struct ndo_fdb_parms. That will make portid as an
explicit argument redundant.

Make the move from argument to structure member for ndo_fdb_get now as
a self-contained change. Proper support for ndo_fdb_add and _del will
be done next.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 drivers/net/vxlan/vxlan_core.c | 4 ++--
 include/linux/netdevice.h      | 4 +++-
 net/bridge/br_fdb.c            | 5 ++---
 net/bridge/br_private.h        | 2 +-
 net/core/rtnetlink.c           | 4 ++--
 5 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 8d2b0cd4b683..c014307a693b 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1399,7 +1399,7 @@ static int vxlan_fdb_dump(struct sk_buff *skb, struct netlink_callback *cb,
 
 static int vxlan_fdb_get(struct sk_buff *skb,
 			 struct nlattr *tb[],
-			 const struct ndo_fdb_parms *parms, u32 portid, u32 seq,
+			 const struct ndo_fdb_parms *parms, u32 seq,
 			 struct netlink_ext_ack *extack)
 {
 	struct vxlan_dev *vxlan = netdev_priv(parms->dev);
@@ -1424,7 +1424,7 @@ static int vxlan_fdb_get(struct sk_buff *skb,
 		goto errout;
 	}
 
-	err = vxlan_fdb_info(skb, vxlan, f, portid, seq,
+	err = vxlan_fdb_info(skb, vxlan, f, parms->portid, seq,
 			     RTM_NEWNEIGH, 0, first_remote_rcu(f));
 errout:
 	rcu_read_unlock();
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 0bfd36057d3a..233584013fc9 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -1093,12 +1093,14 @@ struct netdev_net_notifier {
  * @addr: MAC address of the FDB entry
  * @vid: VLAN ID of the FDB entry, 0 if none
  * @flags: netlink message flags (NLM_F_*) of the request
+ * @portid: netlink port ID of the requester
  */
 struct ndo_fdb_parms {
 	struct net_device	*dev;
 	const unsigned char	*addr;
 	u16			vid;
 	u16			flags;
+	u32			portid;
 };
 
 /*
@@ -1645,7 +1647,7 @@ struct net_device_ops {
 	int			(*ndo_fdb_get)(struct sk_buff *skb,
 					       struct nlattr *tb[],
 					       const struct ndo_fdb_parms *parms,
-					       u32 portid, u32 seq,
+					       u32 seq,
 					       struct netlink_ext_ack *extack);
 	int			(*ndo_mdb_add)(struct net_device *dev,
 					       struct nlattr *tb[],
diff --git a/net/bridge/br_fdb.c b/net/bridge/br_fdb.c
index 8ed7af3e410d..9e2fdcc5ca9b 100644
--- a/net/bridge/br_fdb.c
+++ b/net/bridge/br_fdb.c
@@ -1146,7 +1146,7 @@ int br_fdb_dump(struct sk_buff *skb,
 
 int br_fdb_get(struct sk_buff *skb,
 	       struct nlattr *tb[],
-	       const struct ndo_fdb_parms *parms, u32 portid, u32 seq,
+	       const struct ndo_fdb_parms *parms, u32 seq,
 	       struct netlink_ext_ack *extack)
 {
 	struct net_bridge *br = netdev_priv(parms->dev);
@@ -1161,8 +1161,7 @@ int br_fdb_get(struct sk_buff *skb,
 		goto errout;
 	}
 
-	err = fdb_fill_info(skb, br, f, portid, seq,
-			    RTM_NEWNEIGH, 0);
+	err = fdb_fill_info(skb, br, f, parms->portid, seq, RTM_NEWNEIGH, 0);
 errout:
 	rcu_read_unlock();
 	return err;
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 3f677a34452b..29d785be2f66 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1030,7 +1030,7 @@ int br_fdb_add(struct ndmsg *nlh, struct nlattr *tb[],
 int br_fdb_dump(struct sk_buff *skb, struct netlink_callback *cb,
 		struct net_device *dev, struct net_device *fdev, int *idx);
 int br_fdb_get(struct sk_buff *skb, struct nlattr *tb[],
-	       const struct ndo_fdb_parms *parms, u32 portid, u32 seq,
+	       const struct ndo_fdb_parms *parms, u32 seq,
 	       struct netlink_ext_ack *extack);
 int br_fdb_sync_static(struct net_bridge *br, struct net_bridge_port *p);
 void br_fdb_unsync_static(struct net_bridge *br, struct net_bridge_port *p);
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index e7d683952838..f31549923848 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -5420,10 +5420,10 @@ static int rtnl_fdb_get(struct sk_buff *in_skb, struct nlmsghdr *nlh,
 		.dev = dev,
 		.addr = addr,
 		.vid = vid,
+		.portid = NETLINK_CB(in_skb).portid,
 	};
 
-	err = ops->ndo_fdb_get(skb, tb, &parms, NETLINK_CB(in_skb).portid,
-			       nlh->nlmsg_seq, extack);
+	err = ops->ndo_fdb_get(skb, tb, &parms, nlh->nlmsg_seq, extack);
 	if (err)
 		goto out;
 
-- 
2.56.1

