Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388313;
	b=s/9pxXaJ+b69R3X7mCY5D0QCfuau5NKOOZRXbC1woKmQMbEq+WcyPNpuhRYTYV6iDRe7
	 0A2+FdEGLAxvadEOyiy5vaAMm+3ibnGS7hXFvh9k4w+v55OcU7nG1QvBzMyX0ZqvaiLpu
	 imYWYnnf3kdZUkV61OTK7M5tPiOdrCq7PqnErym7Ss3mu+wOGC0NMDA6nnftfLkO9wxlC
	 sKUmvv1YVvr9xhzF1SAaYWM6jyph934BFPqk+Qy6fqkoubYq8XhmqCfbkhTUovazBig0c
	 PIt8q7vqCALg5iP98aO+3lxUkYxylW+QPt52ukbvwwROOPmihVZBOjSxm1oHLj8EElQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388313;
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
	bh=Q0t1Aa9WRtCzXBlm0VZgY1MFjb9w/EFwmsfTjoC1Pzg=;
	b=jTHabIcplGuFFJqmazch1aCFQUsPMLMMW01gDvcL5y7DDOAOZjwv3h5r+OIfgR5h11JL
	 iDDL7gAwtzYF+B5kZXWfzuYxc2p/JqNBL09vD/vKUY4grA+gTPXgxIsikIK4BmbHfNAYS
	 oRzvA2XKAWm4Sc52V2DEtGbmFQhfP6vKlPhzD16h8aRp5C271v0eY2Bx/NRM5qYCIJR3+
	 L+qRhzLVIRlZHX3+891Yp4au3J7Z00bIKTwu28irIUSELP4Rh73cMIW6BptlrurWX+Xl5
	 UL9loLQ8RdH+T0S/Xaehk5gUBcZWRpCbOe3vhIXLamXgYw5Jj22gkEzCVYkEMQa78iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MB08IFM9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.46
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011046.outbound.protection.outlook.com [40.93.194.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B28606A339
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 12:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B28606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MB08IFM9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YPjcMzzjxfRSp25suSupmb30AYwSd+3FLEymxwbdYD05VR5cS5OANq0eKfHlxeQos6lTDu1flyAhwplWR/izkng4gkqoqYGkokvlcr0rh/qObAoQmOgMssTks/djRhAVXukk/tK1BroEOjFiAudW6sXQVpIahNKlYZ76T1hBgrVW9BL+ombPJGdxueQ/wF/cyikp0MzomWsmgfFZI5DaMX/WKwWIxhdNmY+vVKAlMHtdnTSC4tHeUfGAlghvLgH5QvmTewTHiJ2p6AgtAxbuPFq8pdYV4rL0m5rkniF7HFWStxoi7YjqbyqPJr8yGYay1i+1cdHt8e7q6TBepqobXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q0t1Aa9WRtCzXBlm0VZgY1MFjb9w/EFwmsfTjoC1Pzg=;
 b=yZIPIfDwm7ubfVBgC7P9Ndg0BGAwQBf52kGafpz/dRClwyey40Gyvk3VKIJ1QrzzSdmppfPyjas2MFQvHuvJXcRuQNzqHV32EKKQpO4awXQPeiH2jkJ6orVORK4++JYD/r/HG3nKhYcFBTZBCvxC9RXO+qLdNFEbkl51lxlItab0Kq7w01/QOhZ8I4UgF8vTHhKGFE4kv8bRHZ51c5OUWW3xN/Oio7Tccfca5UB/NovmXt/MxLw0/erZDVAWyvMXJlJ89Pp5ZyJYCFrppYEdYxSBnQ0FvmxqFWxO1OJbOnjBSya/4b18R4iUxjcQwXBXVbBCFR4Qtd7IH8uqIqKijw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q0t1Aa9WRtCzXBlm0VZgY1MFjb9w/EFwmsfTjoC1Pzg=;
 b=MB08IFM9gocYESgMWYXfEr6i7ChFwPZ7Xbhbleav6mM61op34mKaw0vN16IIDDZjaq3G8be71x8iGAf0Tcccrq2cQbTiTvEP7NwGFb/Pbqt6IQ9ZYVnxus91QRGAz3zhGU1IB/sJLRE3m5Fg5LUhIb+fuQH+TJ3EEf4+nHzkocGlN1LQ4WDytM2RYc98i4qANBPC/YmY+zNyEOW45O+k4+8tRX/XkH20jCZA/h485Qv+7LLHEwfZC2yTI70pRmIXp2dMroURKKflwldTauotDk9mwXXoKanY89nUhZq7HhPl1IWifdxWAhlv1GQO7YN7zCAq/0VQ9m33CIoNKBLw3A==
Received: from CH5PR04CA0012.namprd04.prod.outlook.com (2603:10b6:610:1f4::28)
 by CH3PR12MB9454.namprd12.prod.outlook.com (2603:10b6:610:1c7::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 12:45:03 +0000
Received: from CH01EPF000BE942.namprd02.prod.outlook.com
 (2603:10b6:610:1f4:cafe::8d) by CH5PR04CA0012.outlook.office365.com
 (2603:10b6:610:1f4::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:44:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH01EPF000BE942.mail.protection.outlook.com (10.167.244.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:44:59 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:44:44 -0800
Received: from tuxedo.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:44:39 -0800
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
Subject: [PATCH net-next v3 05/13] net: bridge: Pass portid through FDB notifications
Date: Fri, 4 Dec 2026 13:43:48 +0100
Message-ID: <19d4eaa98e6301e32918bc8a28fac7126cc216ca.1796387296.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE942:EE_|CH3PR12MB9454:EE_
X-MS-Office365-Filtering-Correlation-Id: 33e7771d-24a0-41f1-9382-08df52046850
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261022075727099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	cZ5K/xnJwHxc4xZZJrL9yiOSTr6JN2Asn4jS7jvXxrZKL5Td7YmDyrk2HAX5HNURdzkWY/Bdrgr1eq5Mamwn2hbxS0FxzCGYd+W7SjrWgqWvol7mtbQHTYvp79O2Tot+QmBD7m35M//1nHE9lhw65QAgxMyHO2ZvH+Jsx+UvVCE1ybDvvq/S9a1m9wUsmsYYUIKhC7Q1s9v0csrSKzFzkNHgylNJkpcWGobmyV/307B4+z1pgTq1wV1aJYkJFps+dsAR/4v/P56BHf5g6SRvCZETkaciPVTLBcRKh0u0kUaHXTD3EAZlrbdGMGii6SQoW2ThwsmjJdOQQcw9fZkGlwFPwY1VTSvFHUwX9daTzrNnFe9oSMsBtI9a6Up1lrZq8ItyX4neGJNKJ+cwZAZJUgkatDOaaEIiFmv2gxQNUlXFnSj+fLDXy6RzbeHgbKD5MFtGtBWRV3MpHgKVQDKxI9jAAtJ5Csuxi+lkIO/adI+3XLkEXsEXq1FGhbkG7sb/cmRS0BtUfHlMDQzC7OhIaxVskEJonJc9DGpFWpRtofV9nDwkgi1WeDpe7C4uMSkUVCrdH0sNz2LBeRUy8D+4Y59dAwJV9mjIHWLy9ZHvMBBliZ2COF3w5o3RmB1EW45sCEh+nC0IrtkFBi+ammwfVdQYkYHUG4tzGIEe4dK/nX3xB4fU8h+TUFcTjqGVezTvA2w+1iSLkfRhkunWGvg8ig==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VXsGntGEGEByZ29/0w0SGbK4fmA5WoJtOvDzr3mkZ/l9PoaMVMavM+Zp0lKEEOt/s627mlvkNbZnVcd/0WDADc1j9CWmMp8hy8TAA9YWEwUSKSA+AKpDIA0intj20BXDswJ3elE81XrVBXGaj76JfNQ/s2saXneKgWZYZTBgoAFYTwjc+JLAATk1vDjHAzQRLyItZJ9Gf7huUkTqcWoop+xMD7MQVpNwzpe8H/u8wsjZg+6pwFwN7I52sFYSrEdvNYRA+dQ4BekOjAHuV8WXByjBeVqjLDxG037aPkCMAuclmibb10eB9lA/tbgRvM9JBPG+Byg2XImfQdPHzrnWKfkBq8yJhIEcQpzFm6Acf37tqYLJAtZqubGBg59jMCF4bzHjRbvEnilHkThG/FQVR7OV6VccSobNEg7QHlnpOZMJjRpmauPfqG8rCXJpprnP
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:44:59.1795
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 33e7771d-24a0-41f1-9382-08df52046850
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE942.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9454

Add a portid argument to fdb_notify(), fdb_delete(), br_fdb_flush(),
fdb_delete_by_addr_and_port(), __br_fdb_delete() and
br_fdb_external_learn_add(), and use it for the issued RTM_NEWNEIGH /
RTM_DELNEIGH notifications.

Rename br_fdb_update() to __br_fdb_update() and add the portid argument to
that, converting internal callers. br_fdb_update() then becomes a thin
wrapper that just passes zero for portid and retains the prototype for
external callers.

br_fdb_add() and br_fdb_delete() pass on the port ID of the requester. All
other callers (learning, aging, switchdev events, sysfs and
IFLA_BR_FDB_FLUSH handling, as well as br_fdb_delete_bulk()) pass zero, as
before.

As rtnl_fdb_add() and rtnl_fdb_del() do not yet fill in the port ID in
struct ndo_fdb_parms, all notifications are still sent with zero. No
functional change intended.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
 net/bridge/br.c          |  2 +-
 net/bridge/br_fdb.c      | 83 +++++++++++++++++++++++-----------------
 net/bridge/br_netlink.c  |  4 +-
 net/bridge/br_private.h  |  4 +-
 net/bridge/br_sysfs_br.c |  2 +-
 5 files changed, 54 insertions(+), 41 deletions(-)

diff --git a/net/bridge/br.c b/net/bridge/br.c
index d9a39ff98868..76feb286acab 100644
--- a/net/bridge/br.c
+++ b/net/bridge/br.c
@@ -177,7 +177,7 @@ static int br_switchdev_event(struct notifier_block *unused,
 		fdb_info = ptr;
 		err = br_fdb_external_learn_add(br, p, fdb_info->addr,
 						fdb_info->vid,
-						fdb_info->locked, false);
+						fdb_info->locked, 0, false);
 		if (err) {
 			err = notifier_from_errno(err);
 			break;
diff --git a/net/bridge/br_fdb.c b/net/bridge/br_fdb.c
index 45b844a9a1f6..3712e6db90f0 100644
--- a/net/bridge/br_fdb.c
+++ b/net/bridge/br_fdb.c
@@ -176,7 +176,7 @@ static inline size_t fdb_nlmsg_size(void)
 
 static void fdb_notify(struct net_bridge *br,
 		       const struct net_bridge_fdb_entry *fdb, int type,
-		       bool swdev_notify)
+		       u32 portid, bool swdev_notify)
 {
 	struct net *net = dev_net(br->dev);
 	struct sk_buff *skb;
@@ -189,7 +189,7 @@ static void fdb_notify(struct net_bridge *br,
 	if (skb == NULL)
 		goto errout;
 
-	err = fdb_fill_info(skb, br, fdb, 0, 0, type, 0);
+	err = fdb_fill_info(skb, br, fdb, portid, 0, type, 0);
 	if (err < 0) {
 		/* -EMSGSIZE implies BUG in fdb_nlmsg_size() */
 		WARN_ON(err == -EMSGSIZE);
@@ -313,7 +313,7 @@ static void fdb_del_hw_addr(struct net_bridge *br, const unsigned char *addr)
 }
 
 static void fdb_delete(struct net_bridge *br, struct net_bridge_fdb_entry *f,
-		       bool swdev_notify)
+		       u32 portid, bool swdev_notify)
 {
 	trace_fdb_delete(br, f, br_fdb_dst_port(f));
 
@@ -325,7 +325,7 @@ static void fdb_delete(struct net_bridge *br, struct net_bridge_fdb_entry *f,
 			       br_fdb_rht_params);
 	if (test_and_clear_bit(BR_FDB_DYNAMIC_LEARNED, &f->flags))
 		atomic_dec(&br->fdb_n_learned);
-	fdb_notify(br, f, RTM_DELNEIGH, swdev_notify);
+	fdb_notify(br, f, RTM_DELNEIGH, portid, swdev_notify);
 	kfree_rcu(f, rcu);
 }
 
@@ -366,7 +366,7 @@ static void fdb_delete_local(struct net_bridge *br,
 		return;
 	}
 
-	fdb_delete(br, f, true);
+	fdb_delete(br, f, 0, true);
 }
 
 void br_fdb_find_delete_local(struct net_bridge *br,
@@ -445,7 +445,7 @@ static int fdb_add_local(struct net_bridge *br, struct net_bridge_port *source,
 			return 0;
 		br_warn(br, "adding interface %s with same address as a received packet (addr:%pM, vlan:%u)\n",
 			source ? source->dev->name : br->dev->name, addr, vid);
-		fdb_delete(br, fdb, true);
+		fdb_delete(br, fdb, 0, true);
 	}
 
 	fdb = fdb_create(br, br_port_to_dst(source), addr, vid,
@@ -454,7 +454,7 @@ static int fdb_add_local(struct net_bridge *br, struct net_bridge_port *source,
 		return -ENOMEM;
 
 	fdb_add_hw_addr(br, addr);
-	fdb_notify(br, fdb, RTM_NEWNEIGH, true);
+	fdb_notify(br, fdb, RTM_NEWNEIGH, 0, true);
 	return 0;
 }
 
@@ -569,7 +569,8 @@ void br_fdb_cleanup(struct work_struct *work)
 							 this_timer - now);
 				else if (!test_and_set_bit(BR_FDB_NOTIFY_INACTIVE,
 							   &f->flags))
-					fdb_notify(br, f, RTM_NEWNEIGH, false);
+					fdb_notify(br, f, RTM_NEWNEIGH, 0,
+						   false);
 			}
 			continue;
 		}
@@ -579,7 +580,7 @@ void br_fdb_cleanup(struct work_struct *work)
 		} else {
 			spin_lock_bh(&br->hash_lock);
 			if (!hlist_unhashed(&f->fdb_node))
-				fdb_delete(br, f, true);
+				fdb_delete(br, f, 0, true);
 			spin_unlock_bh(&br->hash_lock);
 		}
 	}
@@ -711,7 +712,7 @@ static bool __fdb_flush_matches(const struct net_bridge *br,
 
 /* Flush forwarding database entries matching the description */
 void br_fdb_flush(struct net_bridge *br,
-		  const struct net_bridge_fdb_flush_desc *desc)
+		  const struct net_bridge_fdb_flush_desc *desc, u32 portid)
 {
 	struct net_bridge_fdb_entry *f;
 
@@ -722,7 +723,7 @@ void br_fdb_flush(struct net_bridge *br,
 
 		spin_lock_bh(&br->hash_lock);
 		if (!hlist_unhashed(&f->fdb_node))
-			fdb_delete(br, f, true);
+			fdb_delete(br, f, portid, true);
 		spin_unlock_bh(&br->hash_lock);
 	}
 	rcu_read_unlock();
@@ -863,7 +864,7 @@ int br_fdb_delete_bulk(struct nlmsghdr *nlh, struct net_device *dev,
 	br_debug(br, "flushing port ifindex: %d vlan id: %u flags: 0x%lx flags mask: 0x%lx\n",
 		 desc.port_ifindex, desc.vlan_id, desc.flags, desc.flags_mask);
 
-	br_fdb_flush(br, &desc);
+	br_fdb_flush(br, &desc, 0);
 
 	return 0;
 }
@@ -918,7 +919,7 @@ void br_fdb_cleanup_by_dst(struct net_bridge *br,
 		if (test_bit(BR_FDB_LOCAL, &f->flags))
 			fdb_delete_local(br, p, f);
 		else
-			fdb_delete(br, f, true);
+			fdb_delete(br, f, 0, true);
 	}
 	spin_unlock_bh(&br->hash_lock);
 }
@@ -1000,7 +1001,7 @@ static void __fdb_update(struct net_bridge *br,
 			 struct net_bridge_fdb_entry *fdb,
 			 struct net_bridge_port *source,
 			 struct net_bridge_dst dst,
-			 unsigned long flags)
+			 unsigned long flags, u32 portid)
 {
 	struct net_bridge_port *old_port;
 	struct net_bridge_dst old_dst;
@@ -1057,13 +1058,15 @@ static void __fdb_update(struct net_bridge *br,
 	if (unlikely(fdb_modified)) {
 		trace_br_fdb_update(br, source, fdb->key.addr.addr,
 				    fdb->key.vlan_id, flags);
-		fdb_notify(br, fdb, RTM_NEWNEIGH, true);
+		fdb_notify(br, fdb, RTM_NEWNEIGH, portid, true);
 	}
 }
 
-void br_fdb_update(struct net_bridge *br, struct net_bridge_port *source,
-		   struct net_bridge_vlan *vlan, const unsigned char *addr,
-		   unsigned long flags)
+static void __br_fdb_update(struct net_bridge *br,
+			    struct net_bridge_port *source,
+			    struct net_bridge_vlan *vlan,
+			    const unsigned char *addr, unsigned long flags,
+			    u32 portid)
 {
 	struct net_bridge_dst dst = vlan ? br_vlan_to_dst(vlan) :
 					   br_port_to_dst(source);
@@ -1076,18 +1079,25 @@ void br_fdb_update(struct net_bridge *br, struct net_bridge_port *source,
 
 	fdb = fdb_find_rcu(&br->fdb_hash_tbl, addr, vid);
 	if (likely(fdb)) {
-		__fdb_update(br, fdb, source, dst, flags);
+		__fdb_update(br, fdb, source, dst, flags, portid);
 	} else {
 		spin_lock(&br->hash_lock);
 		fdb = fdb_create(br, dst, addr, vid, flags);
 		if (fdb) {
 			trace_br_fdb_update(br, source, addr, vid, flags);
-			fdb_notify(br, fdb, RTM_NEWNEIGH, true);
+			fdb_notify(br, fdb, RTM_NEWNEIGH, portid, true);
 		}
 		spin_unlock(&br->hash_lock);
 	}
 }
 
+void br_fdb_update(struct net_bridge *br, struct net_bridge_port *source,
+		   struct net_bridge_vlan *vlan, const unsigned char *addr,
+		   unsigned long flags)
+{
+	__br_fdb_update(br, source, vlan, addr, flags, 0);
+}
+
 /* Dump information about entries, in response to GETNEIGH */
 int br_fdb_dump(struct sk_buff *skb,
 		struct netlink_callback *cb,
@@ -1300,7 +1310,7 @@ static int fdb_add_entry(struct net_bridge *br, struct net_bridge_dst dst,
 	if (modified) {
 		if (refresh)
 			WRITE_ONCE(fdb->updated, jiffies);
-		fdb_notify(br, fdb, RTM_NEWNEIGH, true);
+		fdb_notify(br, fdb, RTM_NEWNEIGH, parms->portid, true);
 	}
 
 	return 0;
@@ -1326,8 +1336,8 @@ static int __br_fdb_add(struct ndmsg *ndm, struct net_bridge *br,
 
 		local_bh_disable();
 		rcu_read_lock();
-		br_fdb_update(br, p, vlan, parms->addr,
-			      BIT(BR_FDB_ADDED_BY_USER));
+		__br_fdb_update(br, p, vlan, parms->addr,
+				BIT(BR_FDB_ADDED_BY_USER), parms->portid);
 		rcu_read_unlock();
 		local_bh_enable();
 	} else if (ndm->ndm_flags & NTF_EXT_LEARNED) {
@@ -1337,7 +1347,7 @@ static int __br_fdb_add(struct ndmsg *ndm, struct net_bridge *br,
 			return -EINVAL;
 		}
 		err = br_fdb_external_learn_add(br, p, parms->addr, parms->vid,
-						false, true);
+						false, parms->portid, true);
 	} else {
 		dst = p && vlan ? br_vlan_to_dst(vlan) : br_port_to_dst(p);
 		spin_lock_bh(&br->hash_lock);
@@ -1453,7 +1463,8 @@ int br_fdb_add(struct ndmsg *ndm, struct nlattr *tb[],
 
 static int fdb_delete_by_addr_and_port(struct net_bridge *br,
 				       const struct net_bridge_port *p,
-				       const u8 *addr, u16 vlan, bool *notified)
+				       const u8 *addr, u16 vlan, u32 portid,
+				       bool *notified)
 {
 	struct net_bridge_fdb_entry *fdb;
 
@@ -1461,7 +1472,7 @@ static int fdb_delete_by_addr_and_port(struct net_bridge *br,
 	if (!fdb || br_fdb_dst_port(fdb) != p)
 		return -ENOENT;
 
-	fdb_delete(br, fdb, true);
+	fdb_delete(br, fdb, portid, true);
 	*notified = true;
 
 	return 0;
@@ -1469,12 +1480,13 @@ static int fdb_delete_by_addr_and_port(struct net_bridge *br,
 
 static int __br_fdb_delete(struct net_bridge *br,
 			   const struct net_bridge_port *p,
-			   const unsigned char *addr, u16 vid, bool *notified)
+			   const unsigned char *addr, u16 vid, u32 portid,
+			   bool *notified)
 {
 	int err;
 
 	spin_lock_bh(&br->hash_lock);
-	err = fdb_delete_by_addr_and_port(br, p, addr, vid, notified);
+	err = fdb_delete_by_addr_and_port(br, p, addr, vid, portid, notified);
 	spin_unlock_bh(&br->hash_lock);
 
 	return err;
@@ -1506,12 +1518,13 @@ int br_fdb_delete(struct ndmsg *ndm, struct nlattr *tb[],
 
 	if (parms->vid) {
 		err = __br_fdb_delete(br, p, parms->addr, parms->vid,
-				      notified);
+				      parms->portid, notified);
 	} else {
 		struct net_bridge_vlan *v;
 
 		err = -ENOENT;
-		err &= __br_fdb_delete(br, p, parms->addr, 0, notified);
+		err &= __br_fdb_delete(br, p, parms->addr, 0, parms->portid,
+				       notified);
 		if (!vg || !vg->num_vlans)
 			return err;
 
@@ -1519,7 +1532,7 @@ int br_fdb_delete(struct ndmsg *ndm, struct nlattr *tb[],
 			if (!br_vlan_should_use(v))
 				continue;
 			err &= __br_fdb_delete(br, p, parms->addr, v->vid,
-					       notified);
+					       parms->portid, notified);
 		}
 	}
 
@@ -1600,7 +1613,7 @@ static struct net_bridge_dst br_fdb_resolve_dst(const struct net_bridge_port *p,
 
 int br_fdb_external_learn_add(struct net_bridge *br, struct net_bridge_port *p,
 			      const unsigned char *addr, u16 vid, bool locked,
-			      bool swdev_notify)
+			      u32 portid, bool swdev_notify)
 {
 	struct net_bridge_dst dst = br_fdb_resolve_dst(p, vid);
 	struct net_bridge_fdb_entry *fdb;
@@ -1632,7 +1645,7 @@ int br_fdb_external_learn_add(struct net_bridge *br, struct net_bridge_port *p,
 			err = -ENOMEM;
 			goto err_unlock;
 		}
-		fdb_notify(br, fdb, RTM_NEWNEIGH, swdev_notify);
+		fdb_notify(br, fdb, RTM_NEWNEIGH, portid, swdev_notify);
 	} else {
 		struct net_bridge_dst old_dst;
 
@@ -1671,7 +1684,7 @@ int br_fdb_external_learn_add(struct net_bridge *br, struct net_bridge_port *p,
 			atomic_dec(&br->fdb_n_learned);
 
 		if (modified)
-			fdb_notify(br, fdb, RTM_NEWNEIGH, swdev_notify);
+			fdb_notify(br, fdb, RTM_NEWNEIGH, portid, swdev_notify);
 	}
 
 err_unlock:
@@ -1691,7 +1704,7 @@ int br_fdb_external_learn_del(struct net_bridge *br, struct net_bridge_port *p,
 
 	fdb = br_fdb_find(br, addr, vid);
 	if (fdb && test_bit(BR_FDB_ADDED_BY_EXT_LEARN, &fdb->flags))
-		fdb_delete(br, fdb, swdev_notify);
+		fdb_delete(br, fdb, 0, swdev_notify);
 	else
 		err = -ENOENT;
 
diff --git a/net/bridge/br_netlink.c b/net/bridge/br_netlink.c
index 79c4a54990e2..0a1dd507bbff 100644
--- a/net/bridge/br_netlink.c
+++ b/net/bridge/br_netlink.c
@@ -1001,7 +1001,7 @@ static int br_setport(struct net_bridge_port *p, struct nlattr *tb[],
 			.port_ifindex = p->dev->ifindex,
 		};
 
-		br_fdb_flush(p->br, &desc);
+		br_fdb_flush(p->br, &desc, 0);
 	}
 
 	changed_mask = old_flags ^ flags;
@@ -1431,7 +1431,7 @@ static int br_changelink(struct net_device *brdev, struct nlattr *tb[],
 			.flags_mask = BIT(BR_FDB_STATIC)
 		};
 
-		br_fdb_flush(br, &desc);
+		br_fdb_flush(br, &desc, 0);
 	}
 
 #ifdef CONFIG_BRIDGE_IGMP_SNOOPING
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 9f83a69bab1e..2cd69d9513e8 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -998,7 +998,7 @@ void br_fdb_fini(void);
 int br_fdb_hash_init(struct net_bridge *br);
 void br_fdb_hash_fini(struct net_bridge *br);
 void br_fdb_flush(struct net_bridge *br,
-		  const struct net_bridge_fdb_flush_desc *desc);
+		  const struct net_bridge_fdb_flush_desc *desc, u32 portid);
 void br_fdb_find_delete_local(struct net_bridge *br,
 			      const struct net_bridge_port *p,
 			      const unsigned char *addr, u16 vid);
@@ -1037,7 +1037,7 @@ int br_fdb_sync_static(struct net_bridge *br, struct net_bridge_port *p);
 void br_fdb_unsync_static(struct net_bridge *br, struct net_bridge_port *p);
 int br_fdb_external_learn_add(struct net_bridge *br, struct net_bridge_port *p,
 			      const unsigned char *addr, u16 vid,
-			      bool locked, bool swdev_notify);
+			      bool locked, u32 portid, bool swdev_notify);
 int br_fdb_external_learn_del(struct net_bridge *br, struct net_bridge_port *p,
 			      const unsigned char *addr, u16 vid,
 			      bool swdev_notify);
diff --git a/net/bridge/br_sysfs_br.c b/net/bridge/br_sysfs_br.c
index d2993f187f57..3a05764e607a 100644
--- a/net/bridge/br_sysfs_br.c
+++ b/net/bridge/br_sysfs_br.c
@@ -349,7 +349,7 @@ static int set_flush(struct net_bridge *br, unsigned long val,
 		.flags_mask = BIT(BR_FDB_STATIC)
 	};
 
-	br_fdb_flush(br, &desc);
+	br_fdb_flush(br, &desc, 0);
 	return 0;
 }
 
-- 
2.56.1

