Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043945;
	b=Xm2nJ40Jzrgl0Gl6eTNQduYBqB4vmzVdjMDDd2h64H7THG3OcIhV7JHEt6VVNrKIMzhL
	 R8p0rSqKwyR82ziyd+dXopEQFYrpPd1qlY5rwE104VfjOJIm+93qITvJwgQK2+0nCXp2T
	 cnNZ18yH/HHw9FiZ+4mM9Ptk/2wh0pZwd6MHUWBGGRJPXw5P9QlgznfC2TVhYO/ycl5Ks
	 ScZKANkXXiFmgk4bMizFupTq5Js4B9YHBZPRR8O6GEgaA1E8mj5dgFEsaKF9ntR00UfFP
	 50k16K9Gel8CvpFzKBq4KebavynKYZnJebsrCFCahU0pEzZbBYJopS1CHh+B2R3MZFA==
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
	bh=SPiWJN9sTROSerIqMmLenSEP8Yp3zWJXiJNBcsmiVGs=;
	b=Y4F+HyR7kGW94KO6T7RpZMteqIvdBwUhQw4xsHAh2OmT/62yZnipgxxTDaSh0Vy/N2ys
	 39xYTc9YHqzuAuFVDTgyl9rYq0K3+JZFKZe8umDUYYH/PbMflIh+1yGHLRKqPIZuGRRcs
	 bDglgc6einlubmtQ2TMwPqqE/zpGTK4Z14dWnaYbqqfo0S18uiM6uQwhZEnq4EnDVMNIM
	 kudeCjc2inAzNPqh6ZWEVA6XyWb7qe67LE342+03Yaf1C09wimJi+q7Di08ctgNEZHbOM
	 VuG7gk/Ihw/P9DTfdNL+bCeq/FxUQdqFKwC6q/H1Fm0SWOev2451b+KmxzHXgC9iDNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="V+7F/N7h";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.48
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010048.outbound.protection.outlook.com [52.101.46.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F97E606A334
	for <bridge@lists.linux.dev>; Mon, 30 Nov 2026 13:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F97E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V+7F/N7h
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O/x14h8n40Fg08Bv7KHra3jABLgCTnNrKC5pUUcUHEJwaMr80aKlymFsssdXJevtv3JVQ3XuXflmWKemrjy1xdoCxAF9XqBhk8CUF597wtUiITETihV7QBySctJkji2WdzEBG6WI/2wJ6YKd8lMX6/w5QOlnmVDWMqyGlo+Z8Ug4xWvNMzANm/3X3jItkYYWjlqOd9M9ZwAP38dey8Llqz2uxV0wljrzCwqJITkJXh5gb0li8ku7BWbmIDGcQyKvCiUpa3Z6rPMIoPd6JCrl/+IdA+R++fxhEtI4Pxqeviru9i48lcYMxluNonFLYCFsGtY5dNRS7Votx8H7o0Ogog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SPiWJN9sTROSerIqMmLenSEP8Yp3zWJXiJNBcsmiVGs=;
 b=M+qCXos888g0kom+O24CcTbuNmh/DU0coW03VnjiZirfTPF3rUqk132Dn165alWD0ayz24TeiHgiZzO+wqvYmk6l2VqUcuQQhkHmKIdoLeahZUKx5R/SXHvfPXRkPVJ37dUzRpx7IQejxbXo4PhVBWGE6rjJtM/FFYrrnEOxdwvqFsuN1ldr8DaJasgjF8d+YKWjYV0438jnzuz9I4Is1VVZ+sKUpwjD6IB1atd8ryfiU0mV9T0sJuVo3T7vuA88tpLvlbmUO7GodAwPnwicqqq1lnb7xlDJMIOOXkNCn/NMnosxJ1Wf8P/J0QGUBGJ9zixiWHht62gSxDjzbf/g0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SPiWJN9sTROSerIqMmLenSEP8Yp3zWJXiJNBcsmiVGs=;
 b=V+7F/N7hnAa8dqMAtkZDAommTfC8dpzrbCt4PQgHu+wjmtrOlz0VEgZ/0f0cU660WxZABihKU436J4Zu2/vHJXs2YcVXq8qOdoGiiHoRad87fvfP250vDKAeiAqMuMYgACCNIg9gE2GabSU8XaadwPa4SKrQ2I9oce98f7nDkjHsrigbC1OD5yL3aHsnYli+2pQR6OGsa31Q+St+YpFV8OrYjRwSaabcn807cwVfM1ORdKRjKetT85CO9nVR12MF2PcmR1Zpt9fq7uBnxK2gQvMwZp8y6poWTMWQgx8NWFJVPPVerUo9uGcI/SaSiQPLCvkRtmrRmEkRo65dk4kOiQ==
Received: from SJ0PR05CA0176.namprd05.prod.outlook.com (2603:10b6:a03:339::31)
 by MN2PR12MB4192.namprd12.prod.outlook.com (2603:10b6:208:1d5::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:05:38 +0000
Received: from SJ1PEPF00002327.namprd03.prod.outlook.com
 (2603:10b6:a03:339:cafe::22) by SJ0PR05CA0176.outlook.office365.com
 (2603:10b6:a03:339::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.4 via Frontend Transport; Mon, 30
 Nov 2026 13:05:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002327.mail.protection.outlook.com (10.167.242.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:05:37 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:05:15 -0800
Received: from tuxedo.docsis.vodafone.cz (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:05:08 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>, David Ahern <dsahern@kernel.org>,
	Donald Hunter <donald.hunter@gmail.com>
Subject: [PATCH net-next v2 10/13] netlink: specs: rt-neigh: Extend the delneigh request attributes
Date: Mon, 30 Nov 2026 14:03:26 +0100
Message-ID: <7a506e52d16f9f27ccf76b58bdd0fdd4eacfc6b2.1796041491.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002327:EE_|MN2PR12MB4192:EE_
X-MS-Office365-Filtering-Correlation-Id: 122b1479-913b-4440-1095-08df4ee2a0e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|82310400026|36860700016|1800799024|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	Dnstxa/Xzu23kxxJpRMyes3oOvY8KGwerMVVlLb6jUTPqFjqybtg1Nx2srFkqOPPxiSwxPj0n5zS/N7KjrvMei+cXZquncSJSmxyFMK1/lvFRf96rQ7dSqMmMjmXdRy5iIrBzZMPvwHohj+rhKc1retYqqywY/6ABqCu88vAC0skhqGTJFkBCmeCyeQz2iyG+4FlcdukgZ7ggEpD+cZhOwWEPg/NRZOvRoVaOxvunFUGWGgO1L+IozcWPwM4kxAsCqfExP17Tj9QwjOVzQFPleeoZSHNp35CeuHjKSIoxURiN/AQ2HmUOAkYaL30dUpdi6JkDJ5WQpAHrJXn6VjcBCBWGFYMVRrXchXlwWx3piiHJ6YMY2DagME1XM1WsAcK9ApqdVezS65K/bkJm2i3XX3fXhsdTQdyYYu3zHi1geTpezIoKBG6B8ZTkvQV6f/FCjkcL6vF3YTXboM1Smv+vcRvwVFDZQ/pcgGegyVwpcpjWwvtN6xSr4VQKrSAAp6dRnfBDkAQ6qvZiZOZMYrwDxPa00t9HzK9YSgGe47D6Ob2GfgT5uhWwuW/8h6Xvr/JqAguz3NdSN0EPbORKmjbX825L57+MbBKfL86HEIJcpBvvq/Ac5FF0IGrw2VHfUsWj8LzcMNDhGSI2CHsJ2dbo3rAOY6K31JyXLx4D8TR+Wm67kQMRzsm1DugkdR3jYHvgdLWxQfubiPGg7IQ9xFADw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(82310400026)(36860700016)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Df3dMt3DBexGZISWmr0z+NhVC7Gt5bttEStz5n8zaVAePs0ydfml+zzE7w2qtvaueEwlNjtoSTMLQst67M+14+dCwH2Zrya5vojeEXIIU5bFkPRwk2faMM7r4KZTZykJv4i7HrsNMP+GnRqaid8tWHg55wf/S7mguNkvHAXSDnXFbWIj4TgTy5d+KCO8Ktot5Xsa1DptmaUPdNnEigIeWjc+Uh+rbTbD0OqCT7CUUaYiFFiipkd8EpM1gcSMU0nxnXtC/gLEervDpBR/CSqIygEAPYhjnf5ezCgDUjcpZ+WNoq5Uqn6SRyzIZLXGbzh3Z8cRgJG/ru76okY1KCsgqlblSy+kaXEtK35RuY1dYi7nMVjsrG45vwq4LjzebW4mJr1dATLRjBzyb331VBTqlNjto96ksw+AkNoe7KK4O1YTZd5vTLqn/pUaqtQZQclw
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:05:37.8611
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 122b1479-913b-4440-1095-08df4ee2a0e6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002327.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4192

The kernel accepts more attributes in an RTM_DELNEIGH request than the
spec lists. FDB deletion identifies the entry by NDA_LLADDR and NDA_VLAN,
and bulk deletion (NLM_F_BULK) filters entries by NDA_NDM_STATE_MASK and
NDA_NDM_FLAGS_MASK.

Add lladdr, vlan, ndm-state-mask and ndm-flags-mask to the request
attributes of delneigh, so that these requests can be built through YNL.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
---
CC: David Ahern <dsahern@kernel.org>
CC: Donald Hunter <donald.hunter@gmail.com>

 Documentation/netlink/specs/rt-neigh.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/netlink/specs/rt-neigh.yaml b/Documentation/netlink/specs/rt-neigh.yaml
index 7929e667cc7a..4dd4e3d997f0 100644
--- a/Documentation/netlink/specs/rt-neigh.yaml
+++ b/Documentation/netlink/specs/rt-neigh.yaml
@@ -380,7 +380,11 @@ operations:
           value: 29
           attributes:
             - dst
+            - lladdr
+            - vlan
             - ifindex
+            - ndm-state-mask
+            - ndm-flags-mask
     -
       name: delneigh-ntf
       doc: Notify a neighbour deletion
-- 
2.56.1

