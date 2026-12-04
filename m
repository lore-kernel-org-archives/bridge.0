Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388335;
	b=w22ruQvWS6aLdav+l/wZF979vKhdpTKyTuRTnmLuiTuxfTZg57D928FelZBhrI1QCdSD
	 yBGzgEw+S909PDT5e9XjwCQDjqT+2tsst6ObR1SIUZmuCwoLbdWduTtaYIZ9jkPDc+tmR
	 27ah5gCYhLWDK1kobTyHV6t97S5McxraWGdO84hMc3PLWUjZyLOCRoyJRPG3al8G0hsNU
	 aYhioYf1hWJNis0JKPQQ+SPJ8SSQlnskBHqMNFfFyCaAXRDF+F6xjSNNDBj0O01Yt9pDT
	 IdO+fl4+lRJ0U0/Beq2G+u8do+5+5I3qNU3WNA+KLYFCgWjODlZTU7CShFf6PPbxviQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388335;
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
	bh=9wWkEljcZDae7VmFH/N/+kDnXxgBEDehwvmFFKI+VoY=;
	b=UCU1PGXN0pSltRgB6laN0PXJjyqhoqR1MWC/Ojab+YmeJbeEdf/axmZvd2vaZHoo0SZ+
	 6vEf3dHZ6qxdBcIMqK5dz1cWSLtXM7aRsXaAHWQ6EYhVDHJndSzaAoCROGWcUNF2UNr9R
	 Nb+eU+C26+6M2Fz8t5vZ11CU8uDh+qPCI9F9rCjbr3bvHAz+rxKc9FWNWBmKwIWO42+87
	 NdO2i4em2/v6Ved8cKS//G7E/m8XgV04fdLgwYgBZL2ZuZg9+f7PluGBYQ95rOqWXWKqN
	 4Cfgt5gnyCMh9t1wUJWVvKhuRgkepPBNKIWsTn7CfZSG7ScUwL7CWVj9m7/VeUpPMpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P6Uwhpbf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.18
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012018.outbound.protection.outlook.com [52.101.53.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058F0606A32D
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 12:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 058F0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P6Uwhpbf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u+duprwDalt5K7GFfYwCkIst9mVhKbpgh8eMnxQKUKgVvYnJIfYgu0HM9EMrtL8iOAbKxEs98byKhZ2yk9MqQfbTGdS/qBrlldz05XB52GSZ/0lxPELHfcmW/UdjDYzqQ/c+bSwirga2DQsj4hOJzd3pXo4E4bg3eSwx2rQPbn75MXHB4zg9Y7woL4+Tni3CEf1pP27S494+kJaT5acf8GP0BqPBIEtMDVJb8xg3bQ8PJ8lkurHTLwJZYHozw0xqFBFyAAKOirtGwZw6eP1eRO1ejkX/nNfqPNK11yX9wXk3VDN19RyknrQ1ZzUzRCoVthPk9vAfGpMVLMFou1smew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9wWkEljcZDae7VmFH/N/+kDnXxgBEDehwvmFFKI+VoY=;
 b=FWS4akHaLErtGf/rot/iJ4deH20hasSzOPfgz4Yutvzf1tM790/4FIuvA1peqRmOYGiL0ZGFjyui7xJU7ob+qn6fB8QDkHE+mCxk6R7ct66sDGp6aV+ywL4K5C0Y8GAyRPzUixKStX6Mw+5/KAfJKsnAhaSJ39URzCmfDFn74yTLIxSTPBCgCGH0fwnGFuze2ubOeZbs+5hgSPJMTazF/E4BI5MnKyZNy3Hdlwcxs81kGvNg9mvhnQQp9o9UEaaqo4PdCcIh0E2O3afXtAgJKs0UTVE41XIja2sXsWxsYNR3gfeabY4JQPN9JotM2FGqTmjIdRd6aofUIbLv85Db3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9wWkEljcZDae7VmFH/N/+kDnXxgBEDehwvmFFKI+VoY=;
 b=P6Uwhpbfr5KRcTxKrW8wf1b/rtjNPIMWNTx9+cYdWChczfqbmBs69abY7idg/5AuA21QqmGnpRIECYomguVhN1NSvYmmsom1kdHdRbxQqkr41+GBuQMRv68k5m7aT4lcO7O+UILK51YE212dOx8+K4HNCvtlAVdQ9Hw/f8nThfjt6MVP3cSsNX9RX1303CIgY/lV0rkyN/3cO5IpdkTwibMfCilYNyTuXWWmgHbQhybNS1QvmO6kxKk1w3+6aTuUeZJK/A6YsvYNjyS2v/OygF1lyMlCJwd0bPncLc687jc6QTNZIQrchM4ils6MYlrJyzKkvcuDMlaklT6UCNILAQ==
Received: from CH2PR07CA0039.namprd07.prod.outlook.com (2603:10b6:610:5b::13)
 by DSAPR12MB473869.namprd12.prod.outlook.com (2603:10b6:8:518::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 12:45:30 +0000
Received: from CH2PEPF000166C7.namprd04.prod.outlook.com
 (2603:10b6:610:5b:cafe::23) by CH2PR07CA0039.outlook.office365.com
 (2603:10b6:610:5b::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:45:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH2PEPF000166C7.mail.protection.outlook.com (10.167.244.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:45:30 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:45:17 -0800
Received: from tuxedo.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:45:11 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Donald Hunter <donald.hunter@gmail.com>
Subject: [PATCH net-next v3 11/13] tools: ynl: Add NLM_F_BULK
Date: Fri, 4 Dec 2026 13:43:54 +0100
Message-ID: <3193b6bf0afa7ca8fadb9f821cf43328ce3483b2.1796387296.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C7:EE_|DSAPR12MB473869:EE_
X-MS-Office365-Filtering-Correlation-Id: 889f1090-000f-4fe1-a963-08df52047aa9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|7416014|376014|23010399003|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	9vt4ERz0WGyIJ/pz50AAms2U63dHu8G9PNOKQMryhvAWq2osXnIkQe7nl1EUh7kxF9IJiKalpwyKigMb0SL00js4dkwbnRYGnDsjJPXuX1R+yufvC5R1DX3eU501BHXgN0r4KR4vFv3IDCN5aj3O7Nm3ZbLO4BRQL03zInUarRKiT4IHtOCAd8pnB9HYN6X7qUKRSrpZe1OrRKPNZbhEm+tyBswDUxT6OLCPMSLDe8G735wFD0w0j33jrmKZmYZSsMrQ3J7J5kUp/tqLLebofUTx5zq6p0B9xZf0f7SCoEb9lMQfCvPN6ZE35U8DBQv2kCkTqeZXHZCL+JIwby7TuBELH897nC1mAeJ3iKpNnG62cCVMJ4yEOyDNjv7grhIt2AbI12t5dG7UnHRa3g8Om3QfW+na9pJna9RavyEdkxGFTs3XAS/Oi0sEFQ8CEPhchxBJSLGCk3Me032VTAS/HZxTK5CiCQM3F0b0wPfsd/4vounHmp6RFmcjgGRkHoaicmISu0X9NfcXil2Ks59U52oLQXlBBtrg9vEED1SY8LBShrZ3wf2r9JyfP3t6+s5GDMbvMj0xcQHm6Wh6oBtQEVEHHk9s/sf0g3QjUA3skhJKXOD+8nmeWBPYWmWZ/fSgN/WOOiQOUgsnV4qEPyjVoyB+9dJARiGYI75FS3ru0Uq7uwkC10KYgrt3JRU24h0InlQ69q0hukO318+Lp2vLYA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(7416014)(376014)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zJ9canYy32dp9soyA5DIAN2rC18Wek01VXzeHR3iw1dtUpE4zrW4FNCUG3d5V3uMNx+Yi11U30jij5HhAAvMYp7Yl9uTKDKbD4pXWxNTC0VWyj3UgriRIJRlo46uVXRKgHlLcuCfAX+/E2cG2guGaGHoTNZath0gv0wBfxWeYvLbFXc2BJ+3k0RamZIWw3XoT9ytnFxwlbn5bA9JAP0Y2ke6UMsyPG/VZboG9eF68V4+n3E4YGsRi4I+Mnkg924E/vmSGzDAORoxA+DeSslbZ6DRdQ1fGenJLFemla3OGx++CZwD8X4/dVlAhfpxRUy9qVgJPMnAKeWvcOhteUhb9TcSneLA0TSzXCzgGU7D0ryTOtk921RsQ270vylG3Ndd9tserqIbo+X+bYlyb0F35nCDo79bTsWDjnk7sfpTIXsbIGZUZLQOQ15awKFrjG5E
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:45:30.0064
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 889f1090-000f-4fe1-a963-08df52047aa9
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSAPR12MB473869

Add the NLM_F_BULK flag, which marks a delete request as a bulk delete, to
the netlink flags known to the YNL Python library. It has the same value as
NLM_F_ACK_TLVS, but that one is only used in replies, whereas NLM_F_BULK is
only used in requests.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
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

