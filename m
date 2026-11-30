Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043955;
	b=C25z9V4lxzMbiIjOPK+CRw+y6y+ZL8e4f2Y8RD0+zodD9cMPIeaOtQs5gZXy49N4YRte
	 obqsoeobjw132Mxlm09Fc4DBIXsyxjmIUKbRMTrW5WjVXpI1ptr+COHuxkWGwtrTz+9/Y
	 gjtoWQTeyDjMby0RO8zr4w69lQzV+zif0beA1453645DovRrqsaq57xgUygLqvI1C5Oq/
	 q6san4r55jSlqXHch7nObSqYluzNpGHIlLv+EMHP0QOLInn4iWAg8SYxEDRORcTbyzM2b
	 0dwmyTZvpKh90S4wFcNTQ0/ZWf7f+dil6ifsjmIy8W1DlW9I/WgCev9dBLu4gLL1GqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043955;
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
	bh=buhZNvjatbt8XyHPFYkh+04x4zUeQ86477H6yFYIsYc=;
	b=LJyJjqbVgZC+I3f7zur7R9sPeySqYTi9k0BUqBx39m/Wdeg3gtZEdXk27DzxuBq7XrTC
	 2bjTDhO8cEKnH4g6Bi2hMI+wPSRMZGK47sm4pwJz/AoL1grEl9/ju8NSaRRd3UGR5wsVf
	 VaLB4y7YU33zBFsBZ64zAgESJXJyFdxp8yv4rJs9WKAobWEBF4waJy7a+GTidZm7mUQDL
	 A8L2aLBocVEEV4d/bVU2m6mq/NzoTF3w/bqPXA5j+oOipPimqHsocPTBNn3WQXPmzABjH
	 jEG30mkcik8CDPXzRWSE3YuoCECAxwfTrKWrSEKdizVqb7PmRokrvPt18Syg/LnFqhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KyzI5OEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.6
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012006.outbound.protection.outlook.com [52.101.48.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A41A606A32A
	for <bridge@lists.linux.dev>; Mon, 30 Nov 2026 13:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A41A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KyzI5OEW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QfnY+FV5uRygEgXiZt9zqVylYhqJeRy8VJhjOyXWWyhp7q0nzuPd6CBeUb/5FvIN8L8CfJIp/GWqrqHf2icN9RbQPQTAvIEW1gm/g86cWMBPZF3G//H7Q6tyVl4zBdgoa1uGChdSQYLCMfD53lgXQ7dPDweOj0kFrpIFHC9LnKX0NrriLb1VeocTWljPFDbUcQZBWdjgqPNkhlQ8JBAVbDjAdfIWitIcVqya38GXBJvV8HzsJg9cBRtZjN2s3Pw7v8ZpzaMs+jUpEMTev9n9qbSbe/f4+LsccPSF1MnNwwjHejexaZhy/VMvr9c6oMixt+oFI9cTb4Aim2LzDjs0nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=buhZNvjatbt8XyHPFYkh+04x4zUeQ86477H6yFYIsYc=;
 b=evB1xZgfD4JOWpbdMoO39Tg9wPZLQkn/yjcpnQsdYHpZLOcAOgIRfwrH5qMkHgGT2uPcU+tda/H6JBuvSVTFa6ty1ESpTL9orNAhKrPLkc7A4Ie/Ixrl0HOXq+lwhw/nVbH9hOZXvJYRN74dzT2kDnj+3LLT08wtLhyzXxTzUNWHQcZ40t6gzNE4ivDDAgpflkdF6v3CftilhJKUQTRTsiFHNIsCg+31ntRxhJqJUYvpdBjNVekJTuuUEU/lyjxqCgXbT+C598eaiRC1pV8VBCgQP8D0gC6B7nZwOZzujNwGhBACfHjSK1Oks634h2VU4qk4f1CzHVuSF99+J84ubA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=buhZNvjatbt8XyHPFYkh+04x4zUeQ86477H6yFYIsYc=;
 b=KyzI5OEWyk1LYUdZTyiw27L5Rt1aHGMbsAEzoSxVVQ/kiGUDfGE5wV8ycYtuUXDprxCkwVjpTw9wUk8XLtALKQuBNg6Rld4dPQ+8hCnC++JHduH6UthCmVcP3oMV7Pxzqz2TtEA9UKnhqj9b7OLbAe952gKajg3GLt3aTkTxLD0yWA0iJTywL3/zT7vU+r6lN+IYCWr1Jk1rXATDvSaNLEYcfhoOukRJLPMwowh6itJR1X7MplZuk1xtbyH6IWFo3pl30y8F0gdoTrlJEMoFEZbMK3Xsri6F96RlG7DUnhfr5NN8vFx4PkYJmwhxEQ3r0iLVsvLzs911ySmzGd9LUg==
Received: from SJ2PR07CA0002.namprd07.prod.outlook.com (2603:10b6:a03:505::25)
 by DM4PR12MB6182.namprd12.prod.outlook.com (2603:10b6:8:a8::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:05:43 +0000
Received: from SJ1PEPF00002321.namprd03.prod.outlook.com
 (2603:10b6:a03:505:cafe::7d) by SJ2PR07CA0002.outlook.office365.com
 (2603:10b6:a03:505::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:05:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002321.mail.protection.outlook.com (10.167.242.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:05:43 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:05:21 -0800
Received: from tuxedo.docsis.vodafone.cz (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:05:15 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>, Donald Hunter
	<donald.hunter@gmail.com>
Subject: [PATCH net-next v2 11/13] tools: ynl: Add NLM_F_BULK
Date: Mon, 30 Nov 2026 14:03:27 +0100
Message-ID: <80cb68bb5144888447495b8ca4fd960905ff7db3.1796041491.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002321:EE_|DM4PR12MB6182:EE_
X-MS-Office365-Filtering-Correlation-Id: 57afb51a-d873-4d1a-f66d-08df4ee2a3f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	BoeR0RWorFe0MQ1qzvhG39SD7qrkrrgpAHp4qFb71XLgSpo4lCArmTnjZqZvxsRx94wRSfClqi5zEkkDcHm0abWpsyzpUPSwuW46+2cAulhod0klgdZ9Dp/HVXxQDg3OXgR5POX2wEhd+SfxjhEL9aS8FaK+7+z1ksZAcDYgF5G/Rc3rmYiBOckptScUr2e+VcoWwqzQf6fXlXWJ9GnQI5UeeWz1nVP3CeEkes7nxoELZ/4yhW/UdnBRkdC5+DD+aYjv6aUrT68t30dsfjakwnfdI8Pfj0HNGi4qne2pOvj9wBfZBLh5jXYXOntwvoXvOjEsCeBoIauMnX4l3Si0Wzs2li5P8+hJfnLqlsD4/xjt4i76+jRHrGRadch/4/Ytub0+8RlTAmn+9EBWD4PR5IRiZ0j5Qso9ZCXiPrbDDskWhm6kqC3M3Dj+jVc2tev7SdGyjmwvmL19mQ3B8lllf67OkLrcLjmLGhQ/Lf3zECxt4nlurx5iesQhE2CZWZ/BMoHZ5k+Xdar1/HgggxnKBiUAovudxaqZciHLp3+7QoTMXvEVi4nFUAvyUS3GyrsVWKjQ8tVv9zrlajAhBV1g9qbEtzw9JOrHSbxGdz7RtiUP1ndMz5GXAmGYQ2f4QvCtlZXwR9h07tXCKJMhV/GNuveGWSxVKKpz9zIeLz5bt8AkFak8x9g/OFDl7f9m0dwaexRl6BLLX8XP1uFC++hmQw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kY/TXfcor7AIRgVDU3xjsrWqHq5UfX6452kDEG9XLPtfJJwkMb/w074h6lz5oIMditaV+dNhvY9yVqTo0am2UuOIMT80v31nbWZLQhHlgELfcFbuEEEMioHKcI5WJvCS8jZRZLInAj9kE6XUZ0sUmD/H3M8XUYy+VwuT+FkUefGFykP6uM1JoG0EEpIxuuAL7dTkPkumH0GIKBgIzPuSrnvi7fpzZpN7h7PiH7GrQjmkv21Z8IsvlqRnylJVifBgqL61alkJK5i5TPCAxQGvRan4Gb24KTgjeOtwPPG3DaBl0Ne/K+8V4jjOlletq3X3cyk22ujwSvTFD845vHNpuL6uGVpB7tYorgJCBW0/Xv4vwejVEjJQ/K1zsl72hPjTylch6ScURa66XDekwiaz72FYmn9Fgxf7MZk84waQJeiPVASqb+89Fvs3ymPhHPLx
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:05:43.0133
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 57afb51a-d873-4d1a-f66d-08df4ee2a3f7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002321.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6182

Add the NLM_F_BULK flag, which marks a delete request as a bulk delete, to
the netlink flags known to the YNL Python library. It has the same value as
NLM_F_ACK_TLVS, but that one is only used in replies, whereas NLM_F_BULK is
only used in requests.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
---
CC: Donald Hunter <donald.hunter@gmail.com>

 tools/net/ynl/pyynl/lib/ynl.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/net/ynl/pyynl/lib/ynl.py b/tools/net/ynl/pyynl/lib/ynl.py
index fb5acb8acded..0e9bcd0f2599 100644
--- a/tools/net/ynl/pyynl/lib/ynl.py
+++ b/tools/net/ynl/pyynl/lib/ynl.py
@@ -61,6 +61,8 @@ class Netlink:
     NLM_F_CREATE = 0x400
     NLM_F_APPEND = 0x800
 
+    NLM_F_BULK = 0x200
+
     NLM_F_CAPPED = 0x100
     NLM_F_ACK_TLVS = 0x200
 
-- 
2.56.1

