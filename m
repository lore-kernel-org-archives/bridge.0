Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388300;
	b=ILYzZ+x1GpKiTwDHHEIW44uY8wwvNKWufCPK1sJ9Q/HsC/YKr5UA7eNGHdvX4anBHIVS
	 d8FTt2duCweJ1xOfbkZ61EpuipjZXfP+YUz9i7tT6wngvIBgDzLU3shc05P036OOuY25r
	 E6neuVEVBjMUu5JRM4M+KPDY5W/vJM3jrYeQ8ww5c1IAYkoqKdww62JWc3Htxvzs284DD
	 47vChtF980bV8hkqYYDHeCdVmhF/162DEmKzwF00gMRLHJ0KK0DnSjR3F1KUzACXmsNSb
	 2s44CXBT5r1UaoHlQGp+bqPNcZ7CKKR3dHCvShi0SD8iRYCYHuXafHc9RTP5K6CIX7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388300;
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
	bh=2g7MgqOIVZxZ1PsFPFxOzBXFB/vvP3mA1Pkgy9AlyTQ=;
	b=LB1a8oWc6+sL919ANmw8bUG3u1eWEJ1VsCEMfOZvEF7ed2uuZSlkKjlx7QLB/+d7BVKh
	 rmdh5B/JlwFRY9tkKBI6zzsPYesOmDCTg98MJI0fWKDex3Ha7531gzOl55ScG5BByVtZz
	 8aUV4koLZPxlEDvt0ei/QzphYv+yGCeH8CUw6Yv9mQQIxjzHPMQUvboMO/CYLc+UpbFfL
	 P8PIN4DZKMJqPwZMHenjC2NRjV1eitluXkayWC9UjgNPC/2JOEQhWCuulOYovB/gRCH7X
	 uBAOyh/no/i9T4O/qNb04JocO3nj+bn5piKNhAaU7XDl67GoUztRePb6xXDir8iIPLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YLWyi5z4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.49
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012049.outbound.protection.outlook.com [40.107.200.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0DE606A336
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 12:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0DE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YLWyi5z4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OrRddBt0cThoOarTIb5wVmGvIY6IgZPl3N3rFUxyiClgU06UgB1fj1ifjuysGYaG3EzEJz2n11lddUra+P5y/QS+JxDPDhxPaZUmuOjkJF+sLP6T/00wESjRJya5CP7dDzg9gwkH7ljp+GzzGrw812OBeWhmSOBUW1/hJ4AAxxcCTlWm/ZDjq3nqTWdvCx+U1/RDBSb1yj7XCXx3zaSKqUcmz/Yw1pNMRxAaRSTOqwUppbFiVqJl1G1+K4qov06SqrvXNgHm/TmClisqOYxcTRgaxI5yOicYHMlLpgnydJOpVtvcMXsQqDlxO8dDKrEe/VjjkzcbPhga79akYHpRWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2g7MgqOIVZxZ1PsFPFxOzBXFB/vvP3mA1Pkgy9AlyTQ=;
 b=xnVFMqtsEHZ7IODkTiw7WOHqSr0jeA7+MmRATnQOTv7VXx/YRV8pRqKVRp+ZnXmi2/oMcizOFBpyxngfz4b+HvIvqzsepS4xVH4x7On0QZlq6z6lTdZv3H474YLXYPLQk9JoeMatIx2u6cjAEsIGWxmwnWLrgZ1MPyj0t4Px517BZmKayE6U45U/9+yNmnyvwGPXoNli2JYEcPslHoKMb45NVPsa0zzAm/5igylLEJp6WhoUv8wJ38hDe6JlP5/BnJYQmwZtr402GBdHUdQi500S1qjWqwRaaHQuznp2hZ+Q0uyUDUqaZ8+QoI0w7QQODNu7O4AHab5zM2KtkjNzhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2g7MgqOIVZxZ1PsFPFxOzBXFB/vvP3mA1Pkgy9AlyTQ=;
 b=YLWyi5z4pEfInjf8kiXVVxKa7WSy1rBW3RWdQzmm6QjzrMAGF3D4cBjaoLC76WKDiYrnprxRot0rktmM5ZeDfaWYP90sWTsnNNmiehmtCKYixtsO3el2B0bOdQKzoLn7lfry2KNMWNeTW5aAlizc3YWT4GmQhcSB/biszKptyCfN3/R/EQ3Sawmcit+jgwqn3R89ENYTa7PrG9vgDQYfRIMAM63bu86Cn+KHLzyv3aWbqvh85lJa797OqUhCTxToMQyVGGpnig7Cg9XU89gmSMqV8E9lqsBciWmC9Y/9QV5SMvXuudn9w5edegD1SvCawsvhTcA37z2wc/1T/8ODZA==
Received: from BN9PR03CA0677.namprd03.prod.outlook.com (2603:10b6:408:10e::22)
 by DS3PR12MB999216.namprd12.prod.outlook.com (2603:10b6:8:38d::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 12:44:53 +0000
Received: from BN5PEPF0004698A.namprd02.prod.outlook.com
 (2603:10b6:408:10e:cafe::a3) by BN9PR03CA0677.outlook.office365.com
 (2603:10b6:408:10e::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:44:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698A.mail.protection.outlook.com (10.167.245.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:44:52 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:44:38 -0800
Received: from tuxedo.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:44:33 -0800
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
Subject: [PATCH net-next v3 04/13] net: bridge: Pass struct ndo_fdb_parms a bit further
Date: Fri, 4 Dec 2026 13:43:47 +0100
Message-ID: <5554f0ef488af6477ba92b67a2c37e6b583fdb78.1796387296.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698A:EE_|DS3PR12MB999216:EE_
X-MS-Office365-Filtering-Correlation-Id: 163b3810-264c-44f5-541e-08df5204646c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|7416014|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261021123027099003|261022105027099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261021121427099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	M4N/q8RkXoI2fH7z5JXZ4KdUlhT0fODEqsfpB971Hgm/+gODIrhEUKMCqJtgpq5Do9mT+wSVitHhfmSzn8YFLWmeTdHAH2ML/IvuVnvVdkob+5U6yYOe0qfiOi5RzJF8ga88CEPArsYcxzZUOfCwnJn8TM2CUCS98WKIwuHRJCWutVGPLoMpAutzGEE1S5YnDkRDSTEV1JCnS9D0EmdHgVvQgvWQYBRCLZ+YBMMaSlbzky3aS+ef/2ixDgBgQ/IQuWLC/fUZ0y6p7lDYK5Ybp9O+Umb+joK/eEloi6bTlEYjvYwUyqLTaI2wGhfeIUyo2PFSTL9e/nc/ADqnmf/ewyREQNo34cZrgD5AHX+xTqSq/J49dTpaWsLpZZJ4Es9MEnTwAaTagnYUpERvZsM5LqDZLIULy8/KmqFw7rYVBwjjHObIOx5ebHRTGQooiC0co4LhIN3VuaFPXcOcPuKg3oJUy/GhL04BgvLDXePG50/X42/bZ/L2Ru/cKXj8aF9PhMgJDbf9ZQY9qvVleHlqTxAyX6H/JN3XaY1wRkOUviFE1GlIYf2hSzv8YxVk3IzDZRAjiO6gfza+cOFx6tdGSaVAdwE1+BvCZx9jliKJJ0Rs53DOx2vYh2/6G+XFcNzm6ANhxIDL08kFZu7zTgRkhQKzpZhe+OUGAXclFNB4QVYvaTKVkg6w3uYAquW/qPswF71tMaB4cqgGiXYYXlGpPw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qmAHRtck0b5uBRvpzmew6MaQMtFBi+ibJH6mflE8YPNvX4WymzotS88ag/iLWqZPZ2hwZJAAhOVCMd7xYpX26bkE8/WKrK+ov8DD+BncR3Fv14a9ir+48YBvorBmuSb86LoBv8YPLYvVx1rzDjau1XpEkZZTTzgonOTRb/e1URK7UC43iMuYRHzPHfJa+9sbgCPfyZsd8Ha1niKRn3biagxkei3ChJXjib5VSiAUi5+YIYnxxCI1a5Bdr2G7WEvTLnlSUlsmFHd2cezvS+nUgu9ikmVIYJjCjNKovDeVitv3+OSXnOXSopgAo+Z48T/rpyEYVqg9qlFZF4cf8ctc1EDD2/zJIlas35KsiTxXBJl43niKw+/s/OZ3kTzNy1fjx8UeiV3MSm1bd8V4w0dhiOxyrVnLr982Gde9LFaacLocxHqNmEkQWqJdKeGnfLd0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:44:52.6927
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 163b3810-264c-44f5-541e-08df5204646c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF0004698A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB999216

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
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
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

