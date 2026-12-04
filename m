Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388321;
	b=OTnONea2YqXFDBFTfyViyQ9WZYZLub6yaGopDM5opOXTRcHyX8aLSf1E/QUPHNpDpjxX
	 7tCYN0//DK+XU/l98Ca8dIiARYLOYIntK1n5MVUsb0jx0XuLMwyFjJUgbMCsx6rTJ3UAI
	 TEyuMC0Mr7aETHZDXXbtk3k7bTtmVlw+o73NWy/CxrhDoBSjUZ9a1rvtRKuLxz9wFrB7K
	 pItc3RhFS9Z9n7T+xR7QqIHmAYe7ZX2gpoQloEDeHdx85EZ+0M1qqGxpJxolQOFgE2Gfl
	 bJQXDSjzs25LroCHBCoOA9+GXi/+4yqbzojI+yHAkRIf49WXF99OXcd2wkawvwgRVIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388321;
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
	bh=DN4iNC5IUCYArNaz9iQUDEXndlqY59Z00fyuj3glM10=;
	b=V5SAT5YFghkdFJLn0icMCk+B+dTrKO1oWE/tVR1P81sk73z9EPYS/YlKrsLLmp35Npph
	 BrWFC+T2v7qI5Hj591FL/vU+6DiPOk6eX/5IOP4/ZbEl5EL/Bk0NHjsYZTJc9um0DybXb
	 cLZisFr0imoROXL7tfzMYs3HGuAMr0UxSHQI+dvbSVpsJDXDsQ8xOrP+9lZ8TBnNHGT2y
	 pnc7J4EZCj9DRWyWYuxI0KXmB6VnSmVSIbhZdkleE71tImGmX+mVIZ3eitqHJz8v0S2+R
	 dXpDTDGdrWL02yVT14+BWfpBwjuLxhSyD8tiapAXZ+dTqOyZBSOBNfuS8m9NdQX+bxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dLQFRJ9i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.69
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010069.outbound.protection.outlook.com [52.101.61.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F22C606A332
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 12:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F22C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dLQFRJ9i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SPjnXYRjJVi4cTz0PORl2ooqMArn506kcnjPRBCm3/GH76Ow4G9gqhLWZ+iSQm/j2vY4MaLPYVrQ/PczO1wapo17MrqXK3UUJsEJoaRuOKYj6+UbUmwhsA1jHZXQfi2BYuHZQpz6rXo7/1oKUosNxntDqd4G7shIaC+x7T18GIFyG6A/3IkSV8W1pnNYY07g0m0bdBcf6MwwkpKDHdHrk2ScmolgamhnS3zqKXH0AsQ9YiAfiLDvwTKHA6rP+IMMBdOY+TF+5lZ9EjRXUk3u5rLtTiYbrQ0azNpLMgvlZwHFSDSg70G7r8fEsvRLXB3ZzoGUM4Kb4oqOx8Ia1+hXuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DN4iNC5IUCYArNaz9iQUDEXndlqY59Z00fyuj3glM10=;
 b=hgv0DCpPuJFBqOXWVT59ojX0/TG37lAk6qvAdG5dpHbqoc/uls7UwV+wRK+osM+MFQWzPSeV466g+EAv+8Ln515a0CPmBiH/WmUfYHMS6ZENj1BqO9NjMYSyHYNbaDt49un/4mPuKcrV0ohyHP0NY+VKcqwqRym7p7Z47A2kQNJUfPy6AyEDgXTT4fU93HEiJPSL/xWBrIWzUEXZbuhR9a4XDvGoAiJbn97R1ofJJfK5Jbn8fKSOTvnqlE3iGujN4c0qF9TgvgfBGJs4lAnooODuguOpGIDAdvoU+0KzmSClC88xKcn+uX/HZ809OruG77xOMUQWk/GAC4INlGxxfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DN4iNC5IUCYArNaz9iQUDEXndlqY59Z00fyuj3glM10=;
 b=dLQFRJ9ieg2mVkNngSEOkeq14PDzrq+iC9L9ic70zeqC3gE4PdsT+TyjdzAknrMsfUV0sPEAJRvMCx8Io4A/OIDMHHxlqxw2DQfpEc/iehO/jaXeQfPTO2RRbqaGwjSPiGDQ5cSp9uS8fYpOYN8n7UnpawkwktLB18S8Haljh6Ytj9iURqL7EXRAUU0fluHbj+I3Of26gYHBwLCoCUHI1NolDcwszIePFNTeldKA4bGtBfReC+/igoGPN8h8WZcXk1MMDSiNYf1fWtJUmHdfVko/j5GHQp0qCfLB6UewF0T0KEXZ77Y6lhwOIjJ/BNoxSbgREj5AAE6+4hrRDE3jDw==
Received: from CH2PR14CA0015.namprd14.prod.outlook.com (2603:10b6:610:60::25)
 by MW3PR12MB4459.namprd12.prod.outlook.com (2603:10b6:303:56::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 12:45:13 +0000
Received: from CH01EPF000BE940.namprd02.prod.outlook.com
 (2603:10b6:610:60:cafe::97) by CH2PR14CA0015.outlook.office365.com
 (2603:10b6:610:60::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:45:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH01EPF000BE940.mail.protection.outlook.com (10.167.244.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:45:12 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:45:00 -0800
Received: from tuxedo.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:44:54 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>
Subject: [PATCH net-next v3 08/13] net: rtnetlink: Report port ID in bulk FDB delete notifications
Date: Fri, 4 Dec 2026 13:43:51 +0100
Message-ID: <fd8d96e01840273a55ab62bebc676899415670b9.1796387296.git.petrm@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796387296.git.petrm@nvidia.com>
References: <cover.1796387296.git.petrm@nvidia.com>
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
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE940:EE_|MW3PR12MB4459:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c397a8f-ea8d-40e4-3420-08df52047057
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|7416014|376014|23010399003|6133799003|18002099003|22082099003|10067099003|56012099006|11063799006|261026121527099003|261102123227099003|261009223027099003|261021123027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	NDxd+u7Kmqm0LrR3+3iUCoID6FsMU0NZUPtwm/aIgwEPFGpLU9Oa9ukgE9wXj9N4+70q+d5+D1yEtp6NNLsFvGJJrORIZqARNpljiDOLT69m3m7r1c1b/Mk5Fn3KNFxrO3oq09BBstn16gYFX2Vp2orxJ5f2TH25Y3WqBn/Jn+Oz3cqO+L8Zwh3y9oexskPaJYGbH/fE1UalUTRpA0Nn+wi3SSA6Vx/VIToS2ym/19P1IYUV74Y0jeG8dsmrTZPzXVJ3WJ4HrdLruFFKXfRYfBgJdpZbhtQQszAScSMI3EmQLTiRif8dIv0u2fTDQ3VxKxQewd9s3jzOd9sXrndCJaEYR+Q+3/xiTzxZjcyeGuQX4vPHHnuF7hhEeJeqW6cC1WdX7rWkiajcWj92hCaSlKYH3yR8kVuzYHmx6DsONQTv6SZA7XN2ZgCW7lbvg3PYHsSTNneIh2BjT4po5gjumiwQA8uR5esi7lWXiZ4TzJBhz1h7OCfJ0hInPbrT1fYHGm0RLCUyB/6G4Uoq4GRQZJ0U0ybCqN7khG+vy2jldzFMSE87GAzyvCCVQfGw4/8dFf4avJoKtBHpTK6vK5pEM8KXqme9OjaS6YDvc7UnFlW2CnIxqF7rfY/RYE4Bp7E/EhwrxJvsZLYfA8Zon5qxAIMefIYHfW6coHI1mYMXlTCQAJrOuzZPI2AJ7rG2HUXDC1Kh975lCw5OuuHjgJ6anw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(7416014)(376014)(23010399003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261102123227099003)(261009223027099003)(261021123027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XBRB+qOdxQZzMKhMvwnXMJeYYqgWPkvP7jchki084jSJgXNXBIS0MsCcU1DlEvToD4gfYJkialxGnUhrCU9DIVcEZk6CWTTP9n/2aY+rlFyAZOQdik9xINFqzKgyUlsGnQXmZtXpsIvFmMgNkzmRsMTnUfvbdsSAKVQEzh5EaJoJq2rBQIQXzwHrXkEtVgxsw/Ls+tRFWtmDm0Xxa9+9uedLQhiTtixKnicLEkdRuqldA9mpH9xe6HEj4LH34GnoZaY04DCt44PPuNs/8MngOMfoDIbuyyN7tAKag+370ImQlvBKb86XYlgt7MYsCnwiLffA5YxkyUYzdPG/teu55sO+etu56Mllbxu/pee6mLSVJopQ0ZO0k2/hezZrcgpJhCCSJ+BbLn2FeG3PdCQwdAYb6b2nBpzz38bbvH71pgc6r1IK7Qg6ehhPK+gLtE5P
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:45:12.6478
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c397a8f-ea8d-40e4-3420-08df52047057
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE940.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4459

The previous patch made the notifications resulting from adding, replacing
and deleting bridge and VXLAN FDB entries carry the port ID of the
requester in nlmsg_pid. Bulk deletion (flush) does not go through
ndo_fdb_del, and thus does not take struct ndo_fdb_parms, but goes through
ndo_fdb_del_bulk instead, and still reports zero.

Add a port ID argument to ndo_fdb_del_bulk, and pass the port ID of the
requester from rtnl_fdb_del(). The bridge and VXLAN implementations pass it
on to the flush helpers, which already know how to use it.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
 drivers/net/vxlan/vxlan_core.c | 4 ++--
 include/linux/netdevice.h      | 3 ++-
 net/bridge/br_fdb.c            | 4 ++--
 net/bridge/br_private.h        | 2 +-
 net/core/rtnetlink.c           | 6 ++++--
 5 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 9df2b16a5126..33a5fabfe7bf 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -3208,7 +3208,7 @@ static const struct nla_policy vxlan_del_bulk_policy[NDA_MAX + 1] = {
 					   NTF_ROUTER)
 
 static int vxlan_fdb_delete_bulk(struct nlmsghdr *nlh, struct net_device *dev,
-				 struct netlink_ext_ack *extack)
+				 u32 portid, struct netlink_ext_ack *extack)
 {
 	struct vxlan_dev *vxlan = netdev_priv(dev);
 	struct vxlan_fdb_flush_desc desc = {};
@@ -3266,7 +3266,7 @@ static int vxlan_fdb_delete_bulk(struct nlmsghdr *nlh, struct net_device *dev,
 		desc.dst_ip = ip;
 	}
 
-	vxlan_flush(vxlan, &desc, 0);
+	vxlan_flush(vxlan, &desc, portid);
 
 	return 0;
 }
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 27c0554f66c0..b26cca5f2e9f 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -1358,7 +1358,7 @@ struct ndo_fdb_parms {
  *	Callee shall set *notified to true if it sent any appropriate
  *	notification(s). Otherwise core will send a generic one.
  * int (*ndo_fdb_del_bulk)(struct nlmsghdr *nlh, struct net_device *dev,
- *			   struct netlink_ext_ack *extack);
+ *			   u32 portid, struct netlink_ext_ack *extack);
  * int (*ndo_fdb_dump)(struct sk_buff *skb, struct netlink_callback *cb,
  *		       struct net_device *dev, struct net_device *filter_dev,
  *		       int *idx)
@@ -1638,6 +1638,7 @@ struct net_device_ops {
 					       struct netlink_ext_ack *extack);
 	int			(*ndo_fdb_del_bulk)(struct nlmsghdr *nlh,
 						    struct net_device *dev,
+						    u32 portid,
 						    struct netlink_ext_ack *extack);
 	int			(*ndo_fdb_dump)(struct sk_buff *skb,
 						struct netlink_callback *cb,
diff --git a/net/bridge/br_fdb.c b/net/bridge/br_fdb.c
index 3712e6db90f0..6b1c067974ff 100644
--- a/net/bridge/br_fdb.c
+++ b/net/bridge/br_fdb.c
@@ -797,7 +797,7 @@ static const struct nla_policy br_fdb_del_bulk_policy[NDA_MAX + 1] = {
 };
 
 int br_fdb_delete_bulk(struct nlmsghdr *nlh, struct net_device *dev,
-		       struct netlink_ext_ack *extack)
+		       u32 portid, struct netlink_ext_ack *extack)
 {
 	struct net_bridge_fdb_flush_desc desc = {};
 	struct ndmsg *ndm = nlmsg_data(nlh);
@@ -864,7 +864,7 @@ int br_fdb_delete_bulk(struct nlmsghdr *nlh, struct net_device *dev,
 	br_debug(br, "flushing port ifindex: %d vlan id: %u flags: 0x%lx flags mask: 0x%lx\n",
 		 desc.port_ifindex, desc.vlan_id, desc.flags, desc.flags_mask);
 
-	br_fdb_flush(br, &desc, 0);
+	br_fdb_flush(br, &desc, portid);
 
 	return 0;
 }
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 2cd69d9513e8..4125289f7264 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1024,7 +1024,7 @@ int br_fdb_delete(struct ndmsg *ndm, struct nlattr *tb[],
 		  const struct ndo_fdb_parms *parms, bool *notified,
 		  struct netlink_ext_ack *extack);
 int br_fdb_delete_bulk(struct nlmsghdr *nlh, struct net_device *dev,
-		       struct netlink_ext_ack *extack);
+		       u32 portid, struct netlink_ext_ack *extack);
 int br_fdb_add(struct ndmsg *nlh, struct nlattr *tb[],
 	       const struct ndo_fdb_parms *parms, bool *notified,
 	       struct netlink_ext_ack *extack);
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index e0d411c251aa..e1607a3232c7 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -5001,7 +5001,8 @@ static int rtnl_fdb_del(struct sk_buff *skb, struct nlmsghdr *nlh,
 						       &notified, extack);
 		} else {
 			if (ops->ndo_fdb_del_bulk)
-				err = ops->ndo_fdb_del_bulk(nlh, dev, extack);
+				err = ops->ndo_fdb_del_bulk(nlh, dev, portid,
+							    extack);
 		}
 
 		if (err)
@@ -5025,7 +5026,8 @@ static int rtnl_fdb_del(struct sk_buff *skb, struct nlmsghdr *nlh,
 			/* in case err was cleared by NTF_MASTER call */
 			err = -EOPNOTSUPP;
 			if (ops->ndo_fdb_del_bulk)
-				err = ops->ndo_fdb_del_bulk(nlh, dev, extack);
+				err = ops->ndo_fdb_del_bulk(nlh, dev, portid,
+							    extack);
 		}
 
 		if (!err) {
-- 
2.56.1

