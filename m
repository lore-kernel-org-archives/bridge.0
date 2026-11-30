Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043945;
	b=UylmAIJ1Kt2XTOGrQhW15pVduVSY5aimSkZrcF1t4yvKwNXGktSAzZDdGpPMa8rJL30U
	 Ir++4saUflXzsWlo7mT92O+uobUDsaCeZlk3Ks2tEv1E6ORHh4MrGMTFs+FblAmtskSSs
	 qzrjjhxmoL2W4py+GDX8q51K1qHwA1zSKqjF8wbzBLlrA0wXnt5/ZfWL+W/wM+0OtDR8z
	 kOr6ynjnU7NamiNOOhwKqFgaEIA9mbzubDFn0ZILM35pVqIK1ptZv+WfIwqT4PcNaGVb0
	 V84sr8AxZX87odcIi14pG3pIYHPUtJ/iWa7KHfHz/5C1xifQXoc2LGaAilYrMeh081Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043945;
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
	bh=kCUPoOM/arj8FjVyrKG/X6ey2fiwynFtDHJaQwsT6qE=;
	b=AMO5X/CejfCm19KLRqE9exxU8Xc6ZNUSyTIq597spSH+rm7SEKPEdOR15c8/cbgE+rdr
	 uEB/HkZvpwvw6M6fmXsJmESLwGd1UIJnMhjBERjRghNFiKkQge2HQ8C4e4GMLRAOuGohy
	 31rxS+tAymSp8islWKQyGD6b4Za01NvAKznnn8ONSTGY7WLg0liVL3DHoyc9ipy7D0kUF
	 J4z4dClQabB8R1SG/Cnzvq5gosdv8nsan0ns+P4we3T4Zy1NBHQcFfOScMAA/cttMwR0x
	 Ym7aIelxKZ4tBsnTWT6VVP7ijuewIXs3B7qcHpDfk0Q3dbJv8eeE6o6Ms6sPnhZX5Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hIKL9Kln;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.32
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011032.outbound.protection.outlook.com [40.93.194.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C03606A31C
	for <bridge@lists.linux.dev>; Mon, 30 Nov 2026 13:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C03606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hIKL9Kln
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZQofX3Ay1/irRsUwJrZPPNwI3tjnoNsoCU11yaXQ1tRNhVTPv4G0VtjtDSjzWNTWk9wa2Gna8L6WTltpwfoLeXdzwW3ah9BWi8q94M9NOXhEsTEd3T4VZxq6v6P5tCaGUojj8bhhRGVOMOege+fSvURLFkMLDlxLCKxG+8+WX4eL5efpfHIYBvKML/0Nx1qbU4j6OHrZhw4WyceAuJ0Sdh7KkKQrxRyUo1FpA+kBQAS4vqUm3ZR18YT1v8Mh6uXleszsOm45teqRSpHNkKfZ2/BokdtysR3SlQgSNwZ92uLoRsLH1w108nx9guDVWFDbYWzDOErQHdVyYn+/jLz3jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kCUPoOM/arj8FjVyrKG/X6ey2fiwynFtDHJaQwsT6qE=;
 b=y/+sy4YXTbfPVJ9Im1Dsr5KZIx41i409cg9Qnj74e8zMe/3aqth5GDAVUyOugyrzpWjeXv/EdB9cgRhD7PpVLDKSZZ1z827o9TfyfBxjlyiXErAC9rWGP8rPaLh5vhQwYxMWS0u8ZN9Ax6CwUItOwMDmbBG1D3SBX3HGCFjSwHo3lVse1rHOmVimvvExEtGJnarud2eU4Pof8uFma3ZA7SC5xscWSBo5fxD5mxMP+d5TiXEnCkg9z2RZfA6kR+nVSsQyGM8Hc9aZOa2C7b4Rzyv8xeX/ms/5tmPMJNrrhhAaZJVbVPpBw5QmUB97pF7RSj0z7MV6M+6wkIGrHFduHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kCUPoOM/arj8FjVyrKG/X6ey2fiwynFtDHJaQwsT6qE=;
 b=hIKL9KlnxM+WtcR6ie1nF6SXZoE0c9mlXcAXQ2SD1c4RXC7r5tcMaD3cveR3Q6j9W7mdDZQqKnYaPWxFwpYkSdNedq/zpGTuM35Vb++FgcslooA5+EfTjza5IFiuTnEVN2uMMZjX97+bZeew92YOhuH6jI1CgHZlI+JMyGZHhLXvDqhkiF6oEaldcnnnfaqBUCQi/T1hjzzmGLVdMpiLeOSh1jrfXTYZsOY8GF2mP7GfFUR4wYUXMEtT8imUYIAPIYRAIiseEv+y+7e5dt5VVE2FXq3ISnPDB+Ze6gUFOehwSDgogvbH25pEqTi4IF5oognbtmbHpSeSsXaILy/zWA==
Received: from SJ0PR05CA0117.namprd05.prod.outlook.com (2603:10b6:a03:334::32)
 by DM4PR12MB7719.namprd12.prod.outlook.com (2603:10b6:8:101::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:05:37 +0000
Received: from CO1PEPF00018863.namprd03.prod.outlook.com
 (2603:10b6:a03:334:cafe::66) by SJ0PR05CA0117.outlook.office365.com
 (2603:10b6:a03:334::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Mon, 30
 Nov 2026 13:05:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CO1PEPF00018863.mail.protection.outlook.com (10.167.249.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:05:34 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:05:08 -0800
Received: from tuxedo.docsis.vodafone.cz (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:05:01 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>
Subject: [PATCH net-next v2 09/13] net: rtnetlink: Report port ID in fallback FDB notifications
Date: Mon, 30 Nov 2026 14:03:25 +0100
Message-ID: <034e11193d800cd2777b30ae62d03212654db20f.1796041491.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018863:EE_|DM4PR12MB7719:EE_
X-MS-Office365-Filtering-Correlation-Id: be4db03e-7cf2-44ee-5292-08df4ee29f30
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261102123227099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	cCSBVO1gxMQjghS0frNmMxRO0JQktmQ6FZUw7z06ZSCTf+NzcGD7vVBDi03m5FDQrKrNuW14hxnAzwvNaXa7nC+MPIDOLOh5BeLCYavx7T2SNJNXWDHHLWsmzEPjHHaXsRlFIFIUTmq1dfmu4iy76P2WrKllyhSrv0qldAagQ7kSv82J/8oNEd2gEF8ekfmAYK0olil2ICZfxNGX69tsnstp5MLbiW0iPFg8Hr3HrQAXfwKOyv5kEH9WghBwC/fqqjEzYVFFLWgZQv0WWPuNV0JyKwiCpH+q3ohpqnSfw71JhB68x4jpDACldI3qpBAqVDBEvLFQQ5TO+ss3v/xejfNtQ8Z2eET/SwJBK8FiYF0vMFSHxNLDu+XJvhdKaQ2kCt+eCGdFSIYZ8e7K7HO2THF73Ao9KUwpb3wGmWNnzKiQF4MhLRnZwc7U4YtN0USEc0eIJy3csI+MK9XHtuJnObAxubEBhJtbJ+nuY21a/gpy0FYBQrFsvY05iW5dgcz1dHWUD1f6d547w4A9JBAaKyTqW7JRMe+rCBLKlaCPHJFvePoBESyG/6UTfc5HjGgHyZp+85abaoiMOAbd1WsqzoowSf7lMWNXEcOt2ogoBcpnmHLqbero8POvbKzsF7ycGGV4RmnPmsdCq6lnOg2samN/SGKUO0AueLShIvspxXXzbwwd9MI62y199YTVcai2uyiAbCg1LUGso+zKQ54FDg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jRJWEL6O2QX+Bi7MWsvfDNNKAqJq+ctkNcHdwLlub6UAGDv1ha8z2JbvSlFAjInQFtfdSj6dRftn4IBnFz29x8j1cQgbf3Q+efO1yHS4O5f+mRlcvJyvHpMy8ZqeYADwYswlb/9ewhwzP/nHXSnNE66XUdOfY6RIfPSTFcALA1A44sVfIIt0TU0EBJMvF0D1oZIEropyOSI027VE2sV6cVU5C4VEyE4jSWk3oNZr3fFGnj4LBj7p6oUUhfnzEWfQNtN0CvuDKDjxhuXPF8prUYssv8lrigzdKhUSGCzHfu2eivdzqXqdGPEAWb8E+XMz65MmRfutjC+TEOIuu0d/MfugGt3iRCfLkmY+ZnhvMVst/G7zCp2ecmYx7SL+IIozXhL0kSt/BduKBeBuj8i1PsogGPl7J0wiObwYZ+WgX+VQ5Rb2xYt8oqwy04hSTxMf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:05:34.9239
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be4db03e-7cf2-44ee-5292-08df4ee29f30
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018863.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7719

The previous patch made the bridge and VXLAN drivers report the port ID of
the requester in the FDB notifications that they emit. Other drivers that
implement ndo_fdb_add and ndo_fdb_del, as well as the default
implementations ndo_dflt_fdb_add() and ndo_dflt_fdb_del(), do not send
notifications themselves. Instead rtnl_fdb_add() and rtnl_fdb_del() send
one on their behalf through rtnl_fdb_notify(), and that always uses port ID
of zero.

Pass the port ID of the requester to rtnl_fdb_notify() as well, so that
the notifications sent for these devices carry it in nlmsg_pid just like
the ones from bridge and VXLAN.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 net/core/rtnetlink.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index e1607a3232c7..51713666f0e3 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -4721,7 +4721,7 @@ static inline size_t rtnl_fdb_nlmsg_size(const struct net_device *dev)
 }
 
 static void rtnl_fdb_notify(struct net_device *dev, u8 *addr, u16 vid, int type,
-			    u16 ndm_state)
+			    u16 ndm_state, u32 portid)
 {
 	struct net *net = dev_net(dev);
 	struct sk_buff *skb;
@@ -4732,7 +4732,7 @@ static void rtnl_fdb_notify(struct net_device *dev, u8 *addr, u16 vid, int type,
 		goto errout;
 
 	err = nlmsg_populate_fdb_fill(skb, dev, addr, vid,
-				      0, 0, type, NTF_SELF, 0, ndm_state);
+				      portid, 0, type, NTF_SELF, 0, ndm_state);
 	if (err < 0) {
 		kfree_skb(skb);
 		goto errout;
@@ -4888,7 +4888,7 @@ static int rtnl_fdb_add(struct sk_buff *skb, struct nlmsghdr *nlh,
 
 		if (!err && !notified) {
 			rtnl_fdb_notify(dev, addr, vid, RTM_NEWNEIGH,
-					ndm->ndm_state);
+					ndm->ndm_state, parms.portid);
 			ndm->ndm_flags &= ~NTF_SELF;
 		}
 	}
@@ -5033,7 +5033,7 @@ static int rtnl_fdb_del(struct sk_buff *skb, struct nlmsghdr *nlh,
 		if (!err) {
 			if (!del_bulk && !notified)
 				rtnl_fdb_notify(dev, addr, vid, RTM_DELNEIGH,
-						ndm->ndm_state);
+						ndm->ndm_state, portid);
 			ndm->ndm_flags &= ~NTF_SELF;
 		}
 	}
-- 
2.56.1

