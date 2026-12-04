Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388315;
	b=UEsrlZA8AkHMYUmbUj38jthVXzbx92Qo1JiUiLouwyNfb/WYBEBi1Ta2gbK1pjJwOxWi
	 Gx66UITmRIQ2xi+ehLH7L/ZhkTiUn80eZ43tz7DVYHqybTm2j7mgnZiA9vKWCVTycwCXR
	 LYnNOPIjCYitDePiDwJssZ8DBGQTOj/5oUL3+QkSs8RrHjIj7xGDHY8rFWzBziSJSdqYa
	 tMwtsGijAMe015aj5AqZCK6L/1AmoyodMuG+gFJ+6fulyPBX4X2nl35VoUNXr8GJrLWts
	 X9JvMYaN0otmXHs9Eg3WswBqb4StI0DSxdFkzceGEacyYOqhFEI7SqtnQQQfXIIHOKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388315;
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
	bh=r5A8fWbCdUe2raffjGPZhi2oy0zvMbXXrVJrP4jK+K8=;
	b=TNWrXj+Cbv6ujUgfcIAPA8rGGhRrGfOtgfj3h+ky9M4v2jcsPcinh8Bnm/6lje62Gt44
	 ULuDQ+BvGP5hAc/81lddwTAh1wAmGK1dqIJHNU6Atkvq1h6SepDf68YJN86uMRrcfQ4Qr
	 TUsLlSdzjTuBK6WefngzdPz0mhoh5YVP91uwa6GHCJQvH0+SosdStWFVFuVhbbrpnL6lI
	 MSmOnw2IYbN23YIHh9AoVozlrTQQ9U96p/uwQu65/7Pxni4hyoJDcLz4KUatmLFFxEv8j
	 GsWhyfs6i0JKRpyVluR3/Ve2ikw7D/INIECZppGIVki6G/Ca0+YtNgk6+eRJkMGyBdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P6+alYXd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.27
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010027.outbound.protection.outlook.com [52.101.201.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0194A606A32C
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 12:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0194A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P6+alYXd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s12xedKvp4Db5weqR/DtRsTUTvKYcFS/Da++t7l874UUx56H+VzmYEL6q1YbBq1BBFOOUhTHH0JghgvLnPvnCtQbwsf1qnPWVlxZIlsobfklMeVHpO6g5NtBaOxZap9zFeKvwiwteesZPVQFaLIAWnTs4arm/ZIiObaGYAljCcfSIW5FgwrItfaTFym2jOO6ZhZGCYLRW6h/h9ov3+/+xCmZjbvXNyU1I5Vf0ylfznGnvelh2lyLzc024sl0eSVUMMQ+tiUeoznIMs3DwmPS5U1NvIi1lQ2yKGtJz0mmNv3Zj0edZsPRe2MdkxVPK0y4HlYIDXT/3K2/s5wMRrHwIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r5A8fWbCdUe2raffjGPZhi2oy0zvMbXXrVJrP4jK+K8=;
 b=exjTGbqdMCfKDX/I8imbDKWqFdSCZnzr7aohCjMeqkkAyebG9yfdJkLSsKcu6HK5YHpLuQ5XiJH7rfbAEZ8N7QW1M4KpUpF9K+7lbs3Tg+XFYvEMYNOP0aNL/Z6BZU1DTNDiAxp7xuSjshgVAl3K7wBlcr3JOfGLPOaWND6AQN9GSaZee0Kj1+Yw/GX2+ooKSES0WJCiA+xMEpSRhOyql827D17/vkjVNuxCp0qXmVJPmMlzCWfmVDavWwkGacbPlDVRmLVh/dHzqGDSXhp+PZf8D8ERkVjrM1uj5Ma14SLNiSW/f877DJ3wS9+SyGx1U6Uj5vzZhUSfVH03W11lCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r5A8fWbCdUe2raffjGPZhi2oy0zvMbXXrVJrP4jK+K8=;
 b=P6+alYXdnVXd7oIz/EfToFqUsyIJjA775H0Fh0FvO4QiginKbIHk4s71U8GZJn3TD3QDIJKGWM30efmeXpYo6/LSkUHzXIoQ+MFhQKUeI7vPresL5kz71qmEE200uxv3+eMLTwRkEQBHS8R8ypBnfC1mQAlLuiOfrL4tfAQi5BdWieM2LIETRL5tYLrwjcFr+2Mho55EAygyimIZyy/OpI6lWuTxPbCtfkNvs/fAEKmeQRyuG+ByBWFuPUnlfVs+LKGKGwGORqo6fMIHIzn1idjiGYsVcZB6l5IbLunPu4bTlMi48Zs2cMooihFmyCfDqkyKSUvdacq+DP8ekzMvtQ==
Received: from CH5PR04CA0002.namprd04.prod.outlook.com (2603:10b6:610:1f4::20)
 by SA0PR12MB7074.namprd12.prod.outlook.com (2603:10b6:806:2d5::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 12:45:10 +0000
Received: from CH01EPF000BE942.namprd02.prod.outlook.com
 (2603:10b6:610:1f4:cafe::5c) by CH5PR04CA0002.outlook.office365.com
 (2603:10b6:610:1f4::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:45:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH01EPF000BE942.mail.protection.outlook.com (10.167.244.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:45:09 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:44:54 -0800
Received: from tuxedo.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:44:49 -0800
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
Subject: [PATCH net-next v3 07/13] net: rtnetlink: Report port ID in bridge and VXLAN FDB notifications
Date: Fri, 4 Dec 2026 13:43:50 +0100
Message-ID: <89dabae6ae06918e80f79aa64b7347c3c994a890.1796387296.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE942:EE_|SA0PR12MB7074:EE_
X-MS-Office365-Filtering-Correlation-Id: d601aac5-4fee-4f94-cf52-08df52046eb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|1800799024|23010399003|11063799006|6133799003|22082099003|18002099003|10067099003|261026140227099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	kh8qwsfP8OoHL9nmOtGEEvT6Qdp4CF66jdfkl2hrYN8g6ItvGrfz8SEZLVlSWLEw9HOIvDUbzcqUoipoPE96muaocJFXsChz1Q9riporCDUGQKPrMJCe2BAIo+EQQ9WMfYepc1D+wSVe37sFIb1bUmB1k0JkBUaEqmKRV57yNgcxeja3Ku450iBXIbcf/+CcYm84aRa5rtJFftdNxYWwU4U+2KM4n1GiXegrP/tkHarmcWQ0lK2fIBhD+tP0o7O8TD6g8kjXEy+Q3AeqcYLkp/dam9BAXLGeRfIeretFPE1vpogy8gimycf52NDwsLEizmeg+WnIWrz1EoS9xkUe21nc72BsZkokj84yj1l1jdwl5+NqsHOugSA2u3IJG4/9KaPo+LgGsayn/dqV921QTFcA2XTQuReZUVzDBO2ju5XzO7eGIGt/hhho79VXXYhNjuSB9DoJ6qJF/5IgAnnnVUXyIrQ2rdAngM4YC6WyBkup9OWtkeudA7/HjkRPGdOz1/G2lOkcQjk+krYt1GM9Xqe2oHp8p6IcuR4/hozQOICEVylUCFYKoaTq1LWjx5HAD5fw+ZmC3z1AnHYJaEbiClLhvGmQ+cLmk0oigapAcwOfmC7/hfenoCALHLua/zouKn0p1ED5rPUbnsvZf2+ZSlnpMBXXzXoUVl+1CjPzynZ8b/llihKVrRuiii18vb6unp27kbPbXV/8I5Ylg5oU2A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(22082099003)(18002099003)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cE8woR5YzZxipNDj5OWpxZ27K/HB730mLdfG3DYm44QSdJcENukkqXDdIaaesP9vaeRifR1jPAcFDFq6/eMKHJROJSgiB9utPK7qLHe8bOjTzryCBM0WBuoyKvP53kWqDJERiGmQBcs+4O+8RIWW38AGYkaAMXStMQE+ylthwLV8UvxumOldvReDxLlOehJa3emhday7CV8QotvB9Wbzq28uljs6r7MkYRdOi0CSs/LxtNIdmqG4IA6Om+IGOHTfaBt5aJw+dXTBFy25930cEIJ5edN7yNPvlSTBaZPgJcm0ijisLduJ6zNK/REOwEp0BEWT+bQTDiUv+J1Agr2O7FNmoqt928jb3tvTvhEXUdHN0h640EPjUscMAWhh7IUL1Axmvqxb1n726eDJmS2JnupZNjD9bW4A7NgglmMvyXOo42U/AIbIQ08KM2YLV6OE
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:45:09.9304
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d601aac5-4fee-4f94-cf52-08df52046eb6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE942.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7074

Commit 7b8f7a402d4c ("neighbour: fix nlmsg_pid in notifications") made
neighbour notifications carry the netlink port ID of the process that
triggered them in nlmsg_pid. Similarly route and nexthop update
notifications carry the port ID. This allows applications to tell
their own changes apart from those made by someone else. For
notifications related to FDB entries, port ID is currently always
zero, which makes this sort of notification filtering impossible.

After the preceding patches, port ID is available for bridge and VXLAN
to use by way of the struct ndo_fdb_parms' portid field, and the two
drivers pass the value through to the notifications. The field itself
however has so far been not initialized by rtnl_fdb_add() and
rtnl_fdb_del().

In this patch do that. With that, the RTM_NEWNEIGH and RTM_DELNEIGH
notifications that bridge and VXLAN FDB send carry the port ID.
Notifications that are not a result of a netlink request, such as
those for learning, aging, or switchdev events, still carry zero.

Bulk deletion (flush) goes through ndo_fdb_del_bulk instead, and is
converted in a separate patch.

Drivers other than bridge and VXLAN, which implement ndo_fdb_add and
ndo_fdb_del but fall back to the default implementations, still
report zero as well. That also is converted in a later patch.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
 net/core/rtnetlink.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index f31549923848..e0d411c251aa 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -4857,6 +4857,7 @@ static int rtnl_fdb_add(struct sk_buff *skb, struct nlmsghdr *nlh,
 		.addr = addr,
 		.vid = vid,
 		.flags = nlh->nlmsg_flags,
+		.portid = NETLINK_CB(skb).portid,
 	};
 
 	err = -EOPNOTSUPP;
@@ -4927,6 +4928,7 @@ static int rtnl_fdb_del(struct sk_buff *skb, struct nlmsghdr *nlh,
 {
 	bool del_bulk = !!(nlh->nlmsg_flags & NLM_F_BULK);
 	struct net *net = sock_net(skb->sk);
+	u32 portid = NETLINK_CB(skb).portid;
 	const struct net_device_ops *ops;
 	struct ndmsg *ndm;
 	struct nlattr *tb[NDA_MAX+1];
@@ -4975,6 +4977,7 @@ static int rtnl_fdb_del(struct sk_buff *skb, struct nlmsghdr *nlh,
 			.dev = dev,
 			.addr = addr,
 			.vid = vid,
+			.portid = portid,
 		};
 	}
 
-- 
2.56.1

