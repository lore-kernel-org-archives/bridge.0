Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388295;
	b=3YJEvkRpa44P2Ft9YaUjP9XqC2aR/p05Y3TtQJiT4uD2LuRE86K5ayO89OkUJMHxk0Sp
	 uMTRIeua52OjlprldCB464fyXR1wGEs/qihrVZVtclbWenVK/FVDP0hCX3lyYCPVM/4ZD
	 E2RzoAqEZyYKKDQKwM7/3GOElbhcYtl3+F5y6dt0267j13hj3TTaaGWxLgFv6M/8OhfFO
	 L4bW4GtMXm5DbcMygi+HDDbLyHNKgfVb5UxTQTY8KxpF7fuqrL1oxIdrXdPUsno9pd1Uq
	 FP1ejGQVb9FjGb9cmQvUCNOps5rG79A+oNKZ0O4b/7yBwgv8/RKORUGek+tKBki18/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388295;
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
	bh=EDMVAxpwVK5EbURFJ78oR29Xezy/gLHW7kXyVJ2elko=;
	b=GG0Lrlgjm4aZm4LXoX6WgOpYW+3kv+KuXN7Waak30TWF6MiFIT4KhqadONL6bpwPm7AO
	 SjWL/C+NFmVQx2qDzt95wuPqErUSYnpVuO4E5F1gAYfJ4PXzO15FL5DLVENnC8eXKCycv
	 DXtp7Fhry6OrvS7xrYrnhwRmYZGkWCMjxLstY+K+GJYCezC/kyiWPbIaaWFyzyhf6EJss
	 C8pkLwjLdOa0imQ/EOc/vWY0lDSF+gO4fOQy1OoHA7VgQ6UvbXCb7gTn4ibv8KawEnaES
	 +AL7m6KOMpkcnDh+xuTl05fYYjo8gQSu7oMBAAhGr8KXtFySj9z60kQcFcEJ3nQGHbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RIxoW23F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.38
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010038.outbound.protection.outlook.com [52.101.56.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029D0606A681
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 12:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029D0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RIxoW23F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ao+f7m9fNEJRGfA3fnD7lWPJAJZbNPNIejBuu0BoZtyfVJT483E3EEf2zde1oeiHCa400WmgjRel+nfc+/wYgeKQK1mdKItnJYsxZYI6hYFS0JWD02kDuSRMOVgLEQd9rVcF0/nsR2DZt/dB/916B5F9pdHsB1a6eUg2Dqlqok67XRa/hIst1fkPNRge6Noq9ZxRf1YEuveY/HM4RvPX4d98m3Eh1+c0sOg1bonCau3V+QrpPlmzquW0/RugF12YAqq6EjWI01faS3/i3I6Tux5DolEGUavYC659sDRKyWIx+sHOeYsPh0aiNyfyCDb69k7UhzH+Rdw+qbv5JkeC/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EDMVAxpwVK5EbURFJ78oR29Xezy/gLHW7kXyVJ2elko=;
 b=vnMuqMudpAxf9nCdJBLGyx/2Nz/W87LhmERn5ooGj+M2RHnwFhGuM/2C+M+e7+4uoCSp24kwW01dfTk8fTD14fZIesQE5soJStjeotlM5rMhoN11GS/jiorFFAtMFvT60C5xh1OxzLaXHDXzDCGkMsX/SycvRovjkLTlJ+pXqenxiZX5aHjMg96rLhIRIo9kFhMMKhZeIzWoHrzS109nt+yBnmjdS6/NFdpr8pcWsVXFMVyVsMrGZROtNCVFmiqbR5eD7MKH5QZFS1JjTylgRtiozkYE887HnyLnAPEszJ1ZI5XWaEhbkp8gmu283c2rMvniLlYYHSCZaewjKloTrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EDMVAxpwVK5EbURFJ78oR29Xezy/gLHW7kXyVJ2elko=;
 b=RIxoW23FXce1BnCJ47irFGqAiZdZ/DCrdeYAjpAirEo7Pl3NalviG82apEamrvehtqlHGucvGTYZh4FN32GNqApAHvkfIsI/HeXWqDCoQxtKT2ADqfFEy82V6jev+M+a5EUAMomgHRpGKRzwO59KD50QCYXN168+o21DdluCv8cVReHvCNEJKf9vcFXJNiNJXiU35fCsEqOZGzsMF4IFf3YrckSsR0zTZ1tv6iXHgJWcZ7/ely3QO3ens/v5XXQO14nsTdwN9QBzji3Typ4dv7iQ4oCo14AhqizjZg1HWL71HoGxdy9bgXVzxyypl+IvCMmEiFeqjrRrpxMxReziUQ==
Received: from CH5P220CA0001.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1ef::7)
 by DSVPR12MB985431.namprd12.prod.outlook.com (2603:10b6:8:4fd::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 12:44:49 +0000
Received: from CH01EPF000BE945.namprd02.prod.outlook.com
 (2603:10b6:610:1ef:cafe::8d) by CH5P220CA0001.outlook.office365.com
 (2603:10b6:610:1ef::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.12 via Frontend Transport; Fri, 4
 Dec 2026 12:44:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH01EPF000BE945.mail.protection.outlook.com (10.167.244.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:44:48 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:44:33 -0800
Received: from tuxedo.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:44:27 -0800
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
Subject: [PATCH net-next v3 03/13] net: Pass portid to ndo_fdb_get through the structure
Date: Fri, 4 Dec 2026 13:43:46 +0100
Message-ID: <c750b5bd973afb1f8c31909e9dae66debeb188fb.1796387296.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE945:EE_|DSVPR12MB985431:EE_
X-MS-Office365-Filtering-Correlation-Id: 13cbaf13-611c-45f9-e0d7-08df520461fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|376014|7416014|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	TrYx4kduKjwF6jQuBDw6xZfP+Ue1qdJlG0Qm+Z6mLWsM8WK7lpbazrkQS4wJ2/dPH/7wxbRGSXiwLN01oFLnoRxcZsLc0SHn5sVlKXVgzFCMZ91K5Mj6ucm4il7YY0lAlqN2Kasih8rviRQqXZ/F6VQcl4MCSRYgeR68rp20vgKXbyaI+rXOgAMD+1vdxiYOwFXtqNx9Z6Wv/SIsJL7WsB+PTe2p5Z6pi81cxpsNrTEVQ6XzjhJGFAUVUaPoebImX74aCT7iW6fWOESgI3yiixh0Yl6kL+5CaI2++AwmAOXdEpPQbs6ULSFLNDkrUjzoAsq3oR5TPlEZa2uReF0/7u1fbTioubSjDcXX1cgOHdLQwU5GAx59dW/KiivOYMuAIxJWbeDZmZ9qMIu8ZOpZcyIWq0mVAPaPW6Vas7fVvbzLfJl0x50U+ybURBKmJ9jP6jJGPKowkuIb4n4GHx3pODvXvfcJk9pT+xDia/Fp42NLHBSGFmXsuhDoFtaBU85EGGfZdG1pOGNkboHtubLssdlJMhnk/etlqih/kf35ApIY2XoKTv78XIdCSLo/UTST2CjdP/KC4Qjsg9yyy7fnJ0hN60C+HFe3xobD3L8cyQviDGbZvygt5vLcRZEl51b2Ekof4EyTD+qZCN8Gu9KbOZTN4faArJzqHxEJyTRKzmPNRvqQKGvIsDRFirEeY+9RIy4AmKkyPc/ZYwxaVpVQpQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(7416014)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RE5J4P35Soi9yriduFWceHU/eJniH1MrqmX2G5yIYVFiyaome26h/qZtwAdvrx3w/peMhwVmBSVLaSqxaYd5rOgxDxWyAzCqfbZvilV28jJXRtDpmKtiQedUdYEynX7AiG5WhA83SE/XCYgFGy0r+rIP21fOQGlw5dJvzralw+9aIYvg1CNu/lxv9QxwYg7wiHo4fKGbKuhvfJ8BwP7c7WKXX//RGye30xcV1fAwFufjK6zfzCZexVCXFC5NM1KB3D6Gw+T7YYk7IeCiyuypzFMVZ/WpDjLrnPcg9cPVwAX446hMTDRhx8vGQWevyx6q8zaQoBTJjSg5eVg40n3d7TAGPUxIEK5PUrlA6jYUipTclse43qWmo6BDsr5zW757wZC7OOVV0sUv11TA55pcAvMwfeqhuEQfZry2NJJDR+VMCscY18Ejyj12/f+Y/lhc
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:44:48.5623
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 13cbaf13-611c-45f9-e0d7-08df520461fa
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE945.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB985431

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
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
 drivers/net/vxlan/vxlan_core.c | 4 ++--
 include/linux/netdevice.h      | 4 +++-
 net/bridge/br_fdb.c            | 5 ++---
 net/bridge/br_private.h        | 2 +-
 net/core/rtnetlink.c           | 4 ++--
 5 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 96ae61f326e8..d4e0d78a1f5c 100644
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
index 6d2af23d8bf0..27c0554f66c0 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -1093,12 +1093,14 @@ struct netdev_net_notifier {
  * @addr: MAC address of the FDB entry
  * @vid: VLAN ID of the FDB entry, 0 if none
  * @flags: netlink message flags (NLM_F_*) of the request; ndo_fdb_add only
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
index 7f308b3463d0..9f83a69bab1e 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1031,7 +1031,7 @@ int br_fdb_add(struct ndmsg *nlh, struct nlattr *tb[],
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

