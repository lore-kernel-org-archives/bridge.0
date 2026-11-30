Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044011;
	b=Sl/E0ofqGtLkGoxUv/CanS+2hmPVljvcEF6EATp71Q/jE/pOiEOi7C5kVUHL9CSJdlfL
	 ZeufUkxjk8PtuSCNR9KrisZ53+asBcqGg4F2as7GDUTO541AhXD8O2Lcn0jtU1X9/2aAW
	 eWwvm0nrqyQE0CHHiUbKxCFA2yNVIUkrn0y6m8wDUq2jHr8AQRvcFLCEjcVpR0VWnMXJY
	 /AzI8Hb1n5v5gBZ6vEAOv/OnVAB/njfaxcPvORU6UlQ/pkLholuPx47lMPYymu3EWYu1o
	 PNiKZgOPfek7ma4iRvAeC2PYkdERfjFdHk2y0TNj+BqxkZpdlfmgC+YG0YAf2V4wzpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044011;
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
	bh=chfJti/d+4tQDbQih1qiyMIpP33/P1ZFpWwDw563eYM=;
	b=Zull2/KhhINS1iP7uRTl759a9vVpWUaQd/bfSadwB8MHCMno3rW+y0G+UBG0if/IQISI
	 GPm+zw0tOzvtRJOwSba4+9jmtOnjQ6d2Tmy/rs7i+emzoTXULMlJl0zm75CO3jds3B81g
	 tZtkxqneMRml6ohgk27K2/SmI0UklAUEscLVtrfDayRlAvXvuFSoM8hzIfoLUSEfWbgAU
	 +KgHs2NCOzXzLoYPFKuzdtLqncDVszuahW8IDnqtqSuppRkgbGw5ScLw9z8Q27O8zUMpI
	 8LOpQ05FB8+8EvB2rfwpCFDxODfDHU0uOXaXqxoSIMMpcUhyKi5GRkayUPYpO7rgm8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SpmkAH5J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.9
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010009.outbound.protection.outlook.com [52.101.85.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2300E606A31C
	for <bridge@lists.linux.dev>; Mon, 30 Nov 2026 13:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2300E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SpmkAH5J
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AoFRovtR6FZ3en2CM1coctm6ap2jZTtJuzvrcTrcGw0yigKtLT6bB4xaHjnz+lYzuAmfqEaO3TEegQ0xJjJ6/YlQyBJUk5CvB8wHVehffHDQhnlTE6qZr408YwmbN6tJAt0ReuZe5HejAH/xPKJqKB+dIk4Z8e6sqeOO+OJyc8cr92srV06/18iu2WW2YJ+7TeS1clYOcPxZ9CNr32DTRXRQ5Ec4tkMEVqneld2HYaxcyGMpGDXE0JsnFN47MWhPe0MZazSBGKMFsbGFTjYHW3xVeEIZJ5Sv6GbZLY9atL3BebVJkQJf9EviX8wgE0L7ky/SkGyclJf/5zCz/d0I7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=chfJti/d+4tQDbQih1qiyMIpP33/P1ZFpWwDw563eYM=;
 b=BEagiKx6cU7nyEa7kwZ/ft6emBJVzuFF4ZvRNW5W7zp0jtA4KS0Up8Kx3cbXHqFSB9U1R0rQMEAmlCZSkyVEeN7qPPQ9xpcXnkVZRyUAs4mRiaOgKsE1disHi0hqeFrvdGArvyRJEGR1BnlT7c44M03K0vT1y5g7z8bueB7P41Lic64mmg/gOsm1cnfDXNPNSVqIFbmz4KSNlnAxPJJcxh5iUDf6CLKfhIO2qy2ToiAH/ZCaaxEGH8SfmD0HR+ooqgylJoEoQZftDZBm5qQk2HD/3C9U9CPrF+bIu9Cma69AHOKMzUg/2Rr2BXJALO4CqLM8b9Rpva2rjKyL7J0Mzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=chfJti/d+4tQDbQih1qiyMIpP33/P1ZFpWwDw563eYM=;
 b=SpmkAH5J2p0S1VVk1Ik641J8KyVPO8DNwuDIQzuUwuXSO7QGzH+GlTxVypB+GcL7AuTjjEoox5yBsfsFYkj9nSo5qIvQVmWHL2QDqFaMKrQa1n83UV1GyWiNwg/ON3MT56sJLesPQLF5DiiXRhWyJXw0H4E5E5zsXxglCkBQci/UYZlTIvCo5JbEQJIgpXQoAbIAiwvYvS/y2BAy/oL0FoRQTGoiKXARDljnQUEwfb+30/gOEPezqWuHDcsK5VmJ55BQtJXz2tVZTk7K+NdDrS7Mv0ITcaE7nk1cj8NCahD0PUgS5n8G3ReYFkyjD3ya8oQsKmKfWGJVQGvHYC0NHw==
Received: from SJ0PR13CA0121.namprd13.prod.outlook.com (2603:10b6:a03:2c6::6)
 by DM4PR12MB5939.namprd12.prod.outlook.com (2603:10b6:8:6a::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:05:21 +0000
Received: from SJ1PEPF00002320.namprd03.prod.outlook.com
 (2603:10b6:a03:2c6:cafe::36) by SJ0PR13CA0121.outlook.office365.com
 (2603:10b6:a03:2c6::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 13:05:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002320.mail.protection.outlook.com (10.167.242.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:05:20 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:05:01 -0800
Received: from tuxedo.docsis.vodafone.cz (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:04:55 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>
Subject: [PATCH net-next v2 08/13] net: rtnetlink: Report port ID in bulk FDB delete notifications
Date: Mon, 30 Nov 2026 14:03:24 +0100
Message-ID: <925c3ff002c1fffa263f3828419bc4adce4141bc.1796041491.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002320:EE_|DM4PR12MB5939:EE_
X-MS-Office365-Filtering-Correlation-Id: 80e596db-23e1-4eb2-3fbe-08df4ee296bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	umVdJQvDl9YFymLFXl4cRMEIEshT/BCBgkBy1pRzIVkV6quOkahJLAsBsl1HK2QQQmGbfq1LDTNuARtnL98ptunslFfdsZnOyOyDAkZzUDTh7ZgTvn1aAqCqw1/n26qN1SVw4qx9VZqu+7Xm2OPjNBnOso4w4ZPZoQhrnM1ZHUAZqMvKVmlul5qLYUtHq52+8IAL93ZG8NDX7synuW4KetdNOpue8Fr5JcQv2+RbDmSWcc36CMiCUrx8S54SV+GnFyNRp0keY+vR+oUXbthx4UyF1g4Dx0A/GtjTrhSRpZH46/BKXbXknm5XvLgjGZgUWDZoTuXCcfeayj/0YzgnVwTaqTfM0x08PirKKJJqUkuOJInqo8LtrfA4ofIWkjxeaM7EiB5n4VhoCPvJtAhF45eMKEaA4yVouKAISYPm3rlr1yTJCCdOPFHbTKpzj6InAg9yFU2duLFGvtXzp3mZroCp+AABk64jUOmhR4mFh4EQG4JvhlAcl+/prNCwXFp9AEiCtdpvtyVEYfn2+kkWyZFNWoxfrNEIGXuUjj+t6SWna5PGXm35d3mtCfInrQBVNJZWEIe+6SFaZHsKEMCVZrccjVh6P3SZFynqV5UwgcGCT1Qw/UxpHpV9yMnc4n/7heso6fZvJERjaxBX6A/6pNneRSRhmVDbytK1Z2buKKeEz4MiPZEBrfVgkrd/uJZQRfmCdjzXYinytVDTadKHUA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	EKRJ9ohnrb9r2bOeswSob3RBRe9YaNPfrrbeX4jMmMyvZc4bQbCbr4FVnD8UeaYIrSKVmyUgnP1V5+cIzdFfaaeAZcPEovxvuzH7zSdSCc4WYXeTiyUKD2InKyEESLu0Hyykw0COdlTaXEhJxlL3xt27uPKZd2vw+HYUNN7vMPoUfSOPeWlSu0CU3bEZbhxu5xEWksgH1HGnfiaXXi2vOcQdJ9qP3o5jAgWAxFjj3G/Ig9mn0B2TcOtkiRvFM/JU9yi1L4m/31GDkn7PaxuTXAGcYbrxCLct7o/dyIOlVgwZrcx3ADnlei2PFgXWcm7yLRqdUM6fkc5h/0ug8RtvSBDjxUakyu+F71j6G4gFN/aCgDaX8NyUyIIAisrRgvPurFGjeWjGemGp9dnro8aq2jh1hgf0Wzbfb5H5mTOE/eE3hF++0DBXv7Xfyr1jLGNP
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:05:20.7989
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 80e596db-23e1-4eb2-3fbe-08df4ee296bb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002320.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5939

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
---
 drivers/net/vxlan/vxlan_core.c | 4 ++--
 include/linux/netdevice.h      | 3 ++-
 net/bridge/br_fdb.c            | 4 ++--
 net/bridge/br_private.h        | 2 +-
 net/core/rtnetlink.c           | 6 ++++--
 5 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 9df9f7a8cde7..8725ddd9f79c 100644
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
index 233584013fc9..b2846b586a7f 100644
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
index 4bb45f2baabc..5166ce9606fa 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1023,7 +1023,7 @@ int br_fdb_delete(struct ndmsg *ndm, struct nlattr *tb[],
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

