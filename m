Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043912;
	b=1kJLqlzXJry+9Gsq8suD2rpMnftlvE9UNP1rme/aaGRoX57ZstFqI6TNkI+EQ6+Fmf+C
	 bsnNStABo/McKklF63yvWKIMJKU9LsuMohf1XtHTlJdx+ZHyBjDB59zldoXwejChTKdxM
	 VXs4PrZQvwHgaoswINV+m1U1c0DhhjdR/1PbEcXoc1fxxRhBaIfDJXv3pdt20xOIUNhKU
	 NCcm7Pdln/i4Qeu+0iiiFJh3LnWEvDVzXPfg0hsXWuGuYnjVLqA6y8fIdA21W96tIu1qo
	 FQa9aQHedXDbQ/kFFN8wpKkVNLV7nVwfvSWcQxXLp09i4KuF6xtqOiWTw/srU1jxXoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043912;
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
	bh=47LeNMtDOH+tcjQMrx3ZStqxcgGaXx/7/3PkchAfiI4=;
	b=GYz36uxlCsEFOgwfpxhd3mwaocwSZxtjWOpwOfzoCbFWsqAUjWRRVuJl8IwswWArf0W2
	 fexpdAVr03ZKOUrMJq71kD6ByfDOCiKaRO/oxg1J0U32zokn1y52xQLRImsfQk23LLXKZ
	 KXYbL6bZMk+odXJzBEaA9QhufdWdozkZwSqpRp9FyBbllsB9hZaocVD1pg4fFR9uLpfVH
	 9xXvHfUQvJ60xoCM+UOdn0X/orBObJKD2YNVpmDRnwM9rMpbeNqLAFPSu5dLROgcrb1ar
	 7DDxTCacKOXTnKA/if0vAtKKdjWKeN18AoFwvNvq53k67b9AV0mL5O9SKTzks8Vi3mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C+VKIaZr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.33
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012033.outbound.protection.outlook.com [40.107.209.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5C1606A330
	for <bridge@lists.linux.dev>; Mon, 30 Nov 2026 13:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5C1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C+VKIaZr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NusWdF7nfI5NrmV6YK6qj1W6Gdz2AHO3UK74mHaG0O2x/I2TlgX1KgF5Ynuf7Z4vD1xB3UUFM3uQ/QRSmZbQ4gad1XXMG1LY+HhPC95Rz25who0GRvQvuZWxMthLxcxYV2CywOz+daPuwHun8p/+Mzmfn8ZDoJAxlI+FZuSbkAnN/xDev0kNg/KlT8lMPv53CSjQSVU6gPxWKHAlbRXJIbbU+gvt5E4MtGX+z0JQPPL6N7R6WXp47fs/n3ul04dsdyZSc0ubaA6dS4dKHNuf/WG348eT5MQRKvvTvo020DWiiK45FVrr6qFeYSfkDvWJeRNrKS31dZlp5Ir1SpLrMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=47LeNMtDOH+tcjQMrx3ZStqxcgGaXx/7/3PkchAfiI4=;
 b=QvDzOBxOVCKm1C5UyKxgwEg1Y5WvZsMfF798qUn273JxJB47AMqo9xjnyYiDu7GTnHiFTtEejTsbjZMxquf2CIYlCVIyEL0dabcAYhOwgF7XokV+kpMfE3FkzrHtPJjtc/TsI+gep9xuPvSWR3/JrLlNH8RL2OXBvS3tg4OiZTtrtYwjO/k3aH6WEblvuNEJMXDJd5Q86uufhLs7oeOQ+XOiqh89i8zYRIYaEIw503VglX0isUb8g1v6PmrUzRnf7oRipSX6qmAbfMEQcapX1dcVbvDcUZtYFz5J9pgFHy3qZWLv84AEbt7fCAPzF19nZhUu2IhjDUgzhf44E/RPKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=47LeNMtDOH+tcjQMrx3ZStqxcgGaXx/7/3PkchAfiI4=;
 b=C+VKIaZrkbJiC71aC9A+9vzsoRPiTbUlAl7laz+3CBohh7aKS4DhKzxRGBVoZbWicjnhA3On1MVCMbUJ7Txa85ez5EqB7pwYSqmTVvtYd743vXHWHgeKhr4FgHfu0+dsjo2Al7rltuX8m34ZGFqkx3v5JgK9kWvhVBAlrQkEv9nsL+6ODdMDEp9BbJnwZTeJVNzjtzERI6ZxbgtJnTw8We+z0qR/EESSbffXTjgmjwFqa2mFneSih/YdJcQ1A4eShw1kTqOkKQuXCMTyYvALO1mJf5cGBDRmkjDGnBVErR/+mP0vFc9URtR2He8G+OdV611CpBzrV5iXP4Mrll41pg==
Received: from MW4PR03CA0312.namprd03.prod.outlook.com (2603:10b6:303:dd::17)
 by SA1PR12MB8743.namprd12.prod.outlook.com (2603:10b6:806:37c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:05:04 +0000
Received: from CO1PEPF00018866.namprd03.prod.outlook.com
 (2603:10b6:303:dd:cafe::3a) by MW4PR03CA0312.outlook.office365.com
 (2603:10b6:303:dd::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 13:05:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CO1PEPF00018866.mail.protection.outlook.com (10.167.249.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:05:03 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:04:36 -0800
Received: from tuxedo.docsis.vodafone.cz (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:04:30 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>
Subject: [PATCH net-next v2 04/13] net: bridge: Pass struct ndo_fdb_parms a bit further
Date: Mon, 30 Nov 2026 14:03:20 +0100
Message-ID: <c26b6db3da84e1209dfeb4b29bace485f744aa2a.1796041491.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018866:EE_|SA1PR12MB8743:EE_
X-MS-Office365-Filtering-Correlation-Id: 510afadb-9a0b-4c1d-3a7f-08df4ee28ca9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|11063799006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	QyBXEIu05GVyliASMMlvcYQgYcoaBVOnIx4MgjGpxUgb0GZRFgDXHGIubFyYwF0YKrvEW2Vj8nUPkVHChKlyWEq0cbZlf2ZTA0RMMbzYlivoJbkX2YEQDlk1sU+FEC+Z6jmd9cFhqL/XUoH167bs+aJ2JN7YJSgXeq9nAGXeEK5MMGHXP7VXSqRwyPkTauCt8rIhizYmbmILnk0cyHtZpnfS9rg5ao1IT3ALI9pPUhUjNrWUA9MWcTjX466MYIKGJR+dnyyxnhKMvcch0Q5D51dpiVCRFCPGLT1Lq77fOYTgO8BXbf4xp81YE/gGMPc9CYk+k/65GQZaljG5mpGx1r6D4FxgQQHD29KtOcKvVSXDkamJL7n0O4mnp/znJOuNw3KgRUypQFWHw3Vvks2ohOD9wLt/cbFCn1LOSk0pntuADle/ztcMXAPzvtNwD7rDlpxGk/t0rl+RymLv6qYIefwVTZ6LqusCLDHvOICe6bL6FB9ldoNkV3u2nlgqmaizMbC3ugpo8JM8jwGXP4fHQ3ncrHQHQfAbku3nsYKrjvmHaj7c75JqJSZALdxZSTsCBa+ZRMcSdwNYqJfPQraC1DgoDavmZgH8FHw4ElnMHR7Un1U13QZFdElo01VVt9d3ZorbQFqd7Ad1YyZHLT6Hkli7K2dWouo79qEE/jCroNhRQiij1Ypv12YhbcFLXeh9aQVG25ZiWSvEHzZq2Wlypg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(11063799006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	38y9Fw2UfcysqmEzpQvaN5tj25//YdrADFU3vGauw55jL421UF5zljOWlUq/OoGWNX9dmJyrOGO2jEuzyPN9z3izGk+rI1+ssHcgzetl6CFkW2bIRspmiVAo48o8h3jmV/cd5ne9qXZ9ehDAHziwtFp778mM2Cu158LZWpfHILgE0iVQZgWPeRoSMfEok4khj2tI9hrDGikxvsxs2vbNOo0cHJ6I3BNsFfil7WuMZ2z/Rp+reFoUw01cyLJckQqhtQ/fgx3CKiUWi1S7rt0zO9xUUFBpoQNVeeV9AF4/Ge4m82fV1otouJChTKGkNodFRoUhk65WUvIPEuaMEgW3lFPcv/iMwEmt2hUZtDyRPSa/jSvmWW46cOaGU04BtM2euGCyzWSj/lWgCutyFd7HthvAFwXh9j5m7L7nDjGTTF19WU7fbwa+awuORvPM/Ytn
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:05:03.8266
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 510afadb-9a0b-4c1d-3a7f-08df4ee28ca9
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018866.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8743

__br_fdb_add() and fdb_add_entry() take the FDB address, the netlink
message flags and the VLAN ID as separate arguments. All of these are
already available in struct ndo_fdb_parms, which br_fdb_add() receives from
its caller. Just pass the structure instead.

__br_fdb_add() uses the passed-in vlan parameter to decode VID and passes
that on to fdb_add_entry(). Instead, in br_fdb_add(), prime parms->vid to
the right value, so that when __br_fdb_add() passes the parms structure
through to fdb_add_entry(), the latter can just take the VID from there.
This obeys the principle of least surprise: an add-like function that gets
a parms structure has all add-like parameters properly initialized.

It would also be possible to pass struct ndo_fdb_parms to
br_fdb_external_learn_add(), which would replace addr and vid now and
portid later. But that function is also called from switchdev, where the
appropriate structure would have to be created from scratch, which makes
the benefit less clear. In the end, I left it out.

No functional change intended.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 net/bridge/br_fdb.c | 48 +++++++++++++++++++++++----------------------
 1 file changed, 25 insertions(+), 23 deletions(-)

diff --git a/net/bridge/br_fdb.c b/net/bridge/br_fdb.c
index 9e2fdcc5ca9b..45b844a9a1f6 100644
--- a/net/bridge/br_fdb.c
+++ b/net/bridge/br_fdb.c
@@ -1209,7 +1209,7 @@ static bool fdb_update_dst(struct net_bridge_fdb_entry *fdb,
 
 /* Update (create or replace) forwarding database entry */
 static int fdb_add_entry(struct net_bridge *br, struct net_bridge_dst dst,
-			 const u8 *addr, struct ndmsg *ndm, u16 flags, u16 vid,
+			 struct ndmsg *ndm, const struct ndo_fdb_parms *parms,
 			 struct nlattr *nfea_tb[])
 {
 	struct net_bridge_port *source = br_dst_port(dst);
@@ -1242,12 +1242,12 @@ static int fdb_add_entry(struct net_bridge *br, struct net_bridge_dst dst,
 			return -EINVAL;
 	}
 
-	fdb = br_fdb_find(br, addr, vid);
+	fdb = br_fdb_find(br, parms->addr, parms->vid);
 	if (fdb == NULL) {
-		if (!(flags & NLM_F_CREATE))
+		if (!(parms->flags & NLM_F_CREATE))
 			return -ENOENT;
 
-		fdb = fdb_create(br, dst, addr, vid,
+		fdb = fdb_create(br, dst, parms->addr, parms->vid,
 				 BIT(BR_FDB_ADDED_BY_USER));
 		if (!fdb)
 			return -ENOMEM;
@@ -1256,7 +1256,7 @@ static int fdb_add_entry(struct net_bridge *br, struct net_bridge_dst dst,
 	} else {
 		struct net_bridge_dst old_dst;
 
-		if (flags & NLM_F_EXCL)
+		if (parms->flags & NLM_F_EXCL)
 			return -EEXIST;
 
 		old_dst = br_fdb_dst_read(fdb);
@@ -1271,15 +1271,15 @@ static int fdb_add_entry(struct net_bridge *br, struct net_bridge_dst dst,
 		if (state & NUD_PERMANENT) {
 			set_bit(BR_FDB_LOCAL, &fdb->flags);
 			if (!test_and_set_bit(BR_FDB_STATIC, &fdb->flags))
-				fdb_add_hw_addr(br, addr);
+				fdb_add_hw_addr(br, parms->addr);
 		} else if (state & NUD_NOARP) {
 			clear_bit(BR_FDB_LOCAL, &fdb->flags);
 			if (!test_and_set_bit(BR_FDB_STATIC, &fdb->flags))
-				fdb_add_hw_addr(br, addr);
+				fdb_add_hw_addr(br, parms->addr);
 		} else {
 			clear_bit(BR_FDB_LOCAL, &fdb->flags);
 			if (test_and_clear_bit(BR_FDB_STATIC, &fdb->flags))
-				fdb_del_hw_addr(br, addr);
+				fdb_del_hw_addr(br, parms->addr);
 		}
 
 		modified = true;
@@ -1307,12 +1307,11 @@ static int fdb_add_entry(struct net_bridge *br, struct net_bridge_dst dst,
 }
 
 static int __br_fdb_add(struct ndmsg *ndm, struct net_bridge *br,
-			struct net_bridge_port *p, const unsigned char *addr,
-			u16 nlh_flags, struct net_bridge_vlan *vlan,
-			struct nlattr *nfea_tb[],
+			struct net_bridge_port *p,
+			const struct ndo_fdb_parms *parms,
+			struct net_bridge_vlan *vlan, struct nlattr *nfea_tb[],
 			bool *notified, struct netlink_ext_ack *extack)
 {
-	u16 vid = vlan ? vlan->vid : 0;
 	struct net_bridge_dst dst;
 	int err = 0;
 
@@ -1327,7 +1326,8 @@ static int __br_fdb_add(struct ndmsg *ndm, struct net_bridge *br,
 
 		local_bh_disable();
 		rcu_read_lock();
-		br_fdb_update(br, p, vlan, addr, BIT(BR_FDB_ADDED_BY_USER));
+		br_fdb_update(br, p, vlan, parms->addr,
+			      BIT(BR_FDB_ADDED_BY_USER));
 		rcu_read_unlock();
 		local_bh_enable();
 	} else if (ndm->ndm_flags & NTF_EXT_LEARNED) {
@@ -1336,12 +1336,12 @@ static int __br_fdb_add(struct ndmsg *ndm, struct net_bridge *br,
 					   "FDB entry towards bridge must be permanent");
 			return -EINVAL;
 		}
-		err = br_fdb_external_learn_add(br, p, addr, vid, false, true);
+		err = br_fdb_external_learn_add(br, p, parms->addr, parms->vid,
+						false, true);
 	} else {
 		dst = p && vlan ? br_vlan_to_dst(vlan) : br_port_to_dst(p);
 		spin_lock_bh(&br->hash_lock);
-		err = fdb_add_entry(br, dst, addr, ndm, nlh_flags, vid,
-				    nfea_tb);
+		err = fdb_add_entry(br, dst, ndm, parms, nfea_tb);
 		spin_unlock_bh(&br->hash_lock);
 	}
 
@@ -1422,11 +1422,11 @@ int br_fdb_add(struct ndmsg *ndm, struct nlattr *tb[],
 		}
 
 		/* VID was specified, so use it. */
-		err = __br_fdb_add(ndm, br, p, parms->addr, parms->flags, v,
-				   nfea_tb, notified, extack);
+		err = __br_fdb_add(ndm, br, p, parms, v, nfea_tb, notified,
+				   extack);
 	} else {
-		err = __br_fdb_add(ndm, br, p, parms->addr, parms->flags,
-				   NULL, nfea_tb, notified, extack);
+		err = __br_fdb_add(ndm, br, p, parms, NULL, nfea_tb, notified,
+				   extack);
 		if (err || !vg || !vg->num_vlans)
 			goto out;
 
@@ -1435,11 +1435,13 @@ int br_fdb_add(struct ndmsg *ndm, struct nlattr *tb[],
 		 * vlan on this port.
 		 */
 		list_for_each_entry(v, &vg->vlan_list, vlist) {
+			struct ndo_fdb_parms vparms = *parms;
+
 			if (!br_vlan_should_use(v))
 				continue;
-			err = __br_fdb_add(ndm, br, p, parms->addr,
-					   parms->flags, v, nfea_tb, notified,
-					   extack);
+			vparms.vid = v->vid;
+			err = __br_fdb_add(ndm, br, p, &vparms, v, nfea_tb,
+					   notified, extack);
 			if (err)
 				goto out;
 		}
-- 
2.56.1

