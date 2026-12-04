Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388323;
	b=tn291Fdk95kdPIkODbTR/9ARG+1e0yWpZ9YLBjUIXKn45aJzl0sb5Nj2Pc+r55B9fXTw
	 mv+03X9+Mz37ZXeh7EZs2bRqxuOpr8Wg2IXliI9YyUoHtqxHpP3pRMNyUsrHEayxsqQ/e
	 kYpuZu4hdN7dnTCzWHp9VlLm4Z3Tzkm+g0Dd0t96vNm4EQTzQqX2Werwt7H0EAGoijM3F
	 fWphpW3XCUXzzoRKxROmNe7TDUSwKtundxcRqf9nWBzXY+tLABgbivSYCA7PF5DhLE1dq
	 Cma38qwL7VfoMOE062rhGsW7mHndfzQxJpsXzRXoesJ1LExq/0UOws0Bbx8jYXvk4FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388323;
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
	bh=2oXoezFinmWag8Lcjbcsb6N3KetbdDXXKhesvhBejD0=;
	b=VwuR7ad/3rCv+JMOYO6Q9EMld7vUe6OfEQ4r8OL6XBTCwr8Xay+bLCI297+jnG+ORrC7
	 12ctwswoF5K1CB8HAQYkjj7EVTryadNprx+0QRSm7DPGlO5DmchkwmeUECtlP8A99Ql+g
	 S/E8pS0T8YD3ocS5FZQyy/4Ytlcj5D2ka0iGkuk9+jPPvBQOHdqrzQ0643WbtfCCzFMqJ
	 aU5pj65wwm/P5ac089mtfmyslKz2yvzOIgvPmhc8XL9t8EVP+YMUoai2krjkZa7NNBsVq
	 Sl6onGnad2vPUkQRtLQmSWvLWXXnYOy3foGCW+JAXeVzGFMv4dnb98Hmm7+jhU3lM4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q+1jSp6O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.49
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013049.outbound.protection.outlook.com [40.93.196.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152F5606A33F
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 12:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152F5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q+1jSp6O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zUPLnHgBrTUTz3r//YrowY37dZk6plMPoro+0tT5qEl0MkFYhr4AJhCDC+ztVz2CiWcdGi1O9Ep78ExxGzHHpTFgCKEI/+y2lLQ0eazEBmHj2k8O4jtj5l0qpyMC3zOrBbcQEuJAxzyudXugUBUoZR0pza/AOPa+6TimaKSkIhOTpHMyBRFB+EmfP6sx3udDRsDAStye4Nzq0jc1ILLyiql4chSJG2E+qoYxUjuD1T47yn6pYD0eTxVtClEZn1XzK/meLu8S/sH2WOtBWU9x3wUS9DhMFDUvd0NfSb+c5ED8mbiOzjLS7J9pah0GEVseCpMRC+yoV79tcdVhDW33Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2oXoezFinmWag8Lcjbcsb6N3KetbdDXXKhesvhBejD0=;
 b=C05H97eAmW3c2SsbLpqGg6ehyMZZfHoH8PCgasyXQx2uakwmdLeyZ2UwYwsJkY8mf45AYaXXhaeytnrSyDAmoxpkclLwxVMfU/FI6/MmucXuJyUmGa0ln2IfOkID+lTK3qx1OmHs7v6DMNu047hSwyBrVZhe6ym3JUjxrv6KyiHNsDzDetzxQAldLJjIgu8L/GIz66Xoe70ZrpvpsHy2O+fSx70hArNqDM+05WYmfiocLQ9JmoVw5+UU1sEIkkMzGn9N757YwdvbCER0WW3i+jivoLPQMmNKMhitlrrr6nRqtRaorIE8MP4Sp2bzKXOq+pdW6uoyf1LeGOMAQghx8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2oXoezFinmWag8Lcjbcsb6N3KetbdDXXKhesvhBejD0=;
 b=Q+1jSp6OikbZU02B6He7IdVnnvD2w+9azVafkHQ9NBkn1c7Joh2W3mXUGqopTkHv60DxdG3GezEfxFkN7s1jUqM6LeyUlvy1YCvefpgvqmE3HulJswr3F4145Nw4OC5uRM98ZbGu1+KSraJq6Qws7eR1C0rRXa8+G3DJg25yCznRefrlWb7O0dgT/rmqJ3O4um9ifUjdYn0Z6VKxcu8u4hox1/E16bcJCEalJr6v18JVYuvfD2xyTHOIfvVJabH7eXFfMxuL/L3ZJtEgLrFWhBp4Xh5Uh+yu7U4SSCzybzyWvQ8sFlYOGmUmJ6xfAElT9zvb5Jxn9JOFSQww/yM+MA==
Received: from CH2PR14CA0013.namprd14.prod.outlook.com (2603:10b6:610:60::23)
 by SA1PR12MB7295.namprd12.prod.outlook.com (2603:10b6:806:2b6::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 12:45:17 +0000
Received: from CH01EPF000BE940.namprd02.prod.outlook.com
 (2603:10b6:610:60:cafe::36) by CH2PR14CA0013.outlook.office365.com
 (2603:10b6:610:60::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:45:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH01EPF000BE940.mail.protection.outlook.com (10.167.244.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:45:16 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:45:05 -0800
Received: from tuxedo.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:45:00 -0800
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
Subject: [PATCH net-next v3 09/13] net: rtnetlink: Report port ID in fallback FDB notifications
Date: Fri, 4 Dec 2026 13:43:52 +0100
Message-ID: <7b24903d3ba458bb35bee026f78db1978a14aef6.1796387296.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE940:EE_|SA1PR12MB7295:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ca8c599-d166-4694-d82b-08df520472d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|7416014|376014|82310400026|10067099003|56012099006|261021121427099003|261021123027099003|261026121527099003|261102123227099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	AvezKlnXcckpA217TJYCc9ANlnxoqEQrDiQQZSNpJYOJmC8tWxoDIfcCYDhTKpHEvlVveIIJ8mQyb0CPxIk6abkv4EhyFg7T/ZlG08xYmhJTw4pREg2+WkiG3TMPTtyNigJNRsEes7f4POLfz2SgZiiT0i1f004YNUGuABhUaZfLfN7PI/s4u5yRsKS5i2pWgYWky1Ghq6m/K3LySFpR63CCPA754Ju+5A13wmJoYGksC2th+gGpH//yZICYcV6J+Dch8Nvfxd95ov9M3UHcPVjDaerIzY6HylkjomrsPOwkvCvc4JMfHbSJgG7IXZb3Olxk7BnmFP/mi1BPcpdxEplmndJqlX0X4xrhh+FYFRHUMBOqFIU8E/VqAvTXNBbz4GtAKSZUl72eItU2SydnDfWQANp0/qwXJQSTuRt5MxZ1L6gXQx9Yun1QXyVapvz6/L9IwWNIqsHzMt5knviLeaeCyWG71prLWyivc7J2h+o9csQ1g+IOOLIEGMj1HNbIn/sxlykK2keDO7KwFPK2ts4fy64NP413Sl9522FEVaGFD4hrhlUzd5gYDnQ4Mzq/WqTaTJsrlCYoynuL7ceieiAtrv2hfn7VPCC2+U7NNMz6k54fo1lm4Di80mEsMQaOT+hPM7amVpMY7AL/ENaeqZ4PA7VnNDPGz6FbVBUV+GufSDDABCLdUpzF15ekdaWmpT28HKyrneiVsSOQUSwTtw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(376014)(82310400026)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	11pHeOTAEqVxd3ry52C5w8WXW5u8VUsBOKYT0ujra66gZzlN9egxwlPphZgtlzq3uR5oiqwEVZbNZBQsofQkiovtOEvW5fhHAW/Zu35OJPaIIDPIx1Ukom3MKTyFCyUVwh7vAi4TP9J3tC24D+D3TzCShuelgBxcAGQgBUFsEymUpvGYGdnqOyPG3zisWqe82d+CmPiwG7jHS5N005VFmDxJU3Y21dL6YQTBQzn/qGaFyeo4hwhZA2ougkzTWOReJZ+FKVHtkaaDS4UNsZAxeOcSzcSq/u9xkChv8JecEYxf7egzL9C1ixew97nJCAkyZXrsddQByOfDah8TH8QhZOQ70iPGWBSA5OrhsdANjA6Wcjruvm7c58RGEfC5cbtCR4Y4p75PddJm0AhjfxQu4wuT/shgkKgXPtdHjI2mVgu8rxm+FpqiUwBiFej9EmrO
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:45:16.8618
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ca8c599-d166-4694-d82b-08df520472d8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE940.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7295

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
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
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

