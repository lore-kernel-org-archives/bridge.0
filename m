Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388335;
	b=UyUSivvpPMmkLE0HUubIaUEteH9dsrXDngbeHSwquDP+KtIudMYiO4sVabJmje5HwccT
	 5cINkl5hx7RPSFQtGz5Aq6cC0KTyNYGbsZy6Hn+bshOq60rPmpz7KUu/Qs2AcaIe7/Yc7
	 JlLlbgfKnL1rLNnPsAixQIYy7nqsSniy7XUQewaINMarPZ4f/uUAxzhMXE+WYOCEPfCKb
	 3E7DebGsxznm0rVL8BFr+ByYtTv3eR19R5Wz0j43nG4+6UUJtiU7lSE4lp8UCu1ri+B3s
	 GNV8hfG7C96OmPc4jYgNxaJ/Bhm8Z5OxWgMuKG4Ta89qgoH0gpY/nu5hKGWvqOfHFjQ==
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
	bh=WT4gwmy4ptWG5m7t7YCGGxiTM54/h5NXlUaQPfxxJL4=;
	b=brGgQ54HRBSRAZrRH1oHePT9X29xwpuqWVcin5Ktx2jY9P0lbJYP56XzPtpZ7mJqfice
	 nJnQp3k/TcB/r67JpJDWit+60fbf/LPXJL5FNY4cnAORNO4nIbEI6HwKu8EbjxhsGT+Ka
	 OJi+3TPZmUj84Y4FrCpyrerk7FY0XKvbYCy9qnMuIZFGIWJbsCOScU/czxz0xXJvO5TP0
	 SLSwSqA7v4lVXts+NLJr/84BMTu/qxVx6hI7tuBz1Hiiiwxafunl5wEHvg+QePnaPCIAH
	 yyhLiknulszOWWpi75DTkaTn8jLuMEvpIPinqBcvZSpbQsYWZ5b0rWDVRlyV4aymmbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z+RT1zdG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.22
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012022.outbound.protection.outlook.com [40.107.209.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887A5606A33B
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 12:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 887A5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z+RT1zdG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zTaGicULqnbbFAoYGvoW6YuA+IkrgwuS9osXNyBxCAgk0JUi/o+V1xVNac/TP8XkcknUFov5P7EwXP7GDMA20XNGuCeWgEpuTqX8vrSfyc0i1cuqILU07G+5c99WKS0ymJa6YN77kIKuZJrw8nnhpRel4+qvq5cB38seqsRs2KM1o8xqm0AJPgC8eyffJH7h77BFB2ACL8v9QhAFp0oC68jAnT0CSfDR7HtqUSpqSn6peekgJ+6uELT3ZEpnkGOhXZs5shFlef4B2zfv/s4HpLZVxgrbKGK05U7w8ZpEYYIJVq33G+3tuouMp5fc4rXauLTTGA6Se2rL+Qt3onmgwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WT4gwmy4ptWG5m7t7YCGGxiTM54/h5NXlUaQPfxxJL4=;
 b=NjZcWPrLKeUkbwWnuvLZEAkBEcO/9SQEXeFqUMBBK29Sx8bz/Oc1D99xtyziakHxW4i/TAn8udsFapdjEKPYXSKM5PSbTzIt+fBVccte/Jv/WMbNDAFqiLG3L6xJPZ1pXJoA/wOV5EyX1R9M0DXlm9MfkHfhI2wjicU+fC/AkOQEFM5Dft1jZnJKt2Djd//K6N1dUtCA4fFXCwfPW/HeNpASuEONiqeMhJvUn+mOSfojgB2tqPwXtFu2xSx7Hzlab2rEeC4RvOCftlyXUXhlkcDdoWuMeYMiRv+e0Xokd5xaom3WzSKmaWmzxGerMRIExqTQ0E8wWArbLdwnwTAmSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WT4gwmy4ptWG5m7t7YCGGxiTM54/h5NXlUaQPfxxJL4=;
 b=Z+RT1zdGfuC+syQtYmo8afQtIi5xplCZAqNU2lP+owIEAUSOQ8EECgdPPYaWM5ZzgMDB50WB7eL2e5cxVZUIBFJ1KH/9LbYm/qh3IJc19zONHLgrZ1l0ZBtdoUFo6R+wwxOAgVyh6/vTv/cbYMBpk2TIRR1lBzSh0LIOPPxEnLnLxlDC5YSg5QSz+WHOgsb92JMXruLu3DnJ0ZAO5c5P8LP8S2XP7xZVfPxVxQCSGHYQybKM5YXK8T5QaAqZaI+UJl5/uf1w65cNV6a8f+6c0S82mPG0a9HPVVzZk0mH5xocTgHUuIKXmRzmlloKqt24XVVVYKzpGVCpbJfalmMe3Q==
Received: from CH2PR12CA0005.namprd12.prod.outlook.com (2603:10b6:610:57::15)
 by CH3PR12MB9342.namprd12.prod.outlook.com (2603:10b6:610:1cb::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 12:45:24 +0000
Received: from CH01EPF000BE941.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::38) by CH2PR12CA0005.outlook.office365.com
 (2603:10b6:610:57::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Fri, 4
 Dec 2026 12:45:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH01EPF000BE941.mail.protection.outlook.com (10.167.244.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:45:24 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:45:11 -0800
Received: from tuxedo.mtl.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:45:05 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, David Ahern <dsahern@kernel.org>, "Donald
 Hunter" <donald.hunter@gmail.com>
Subject: [PATCH net-next v3 10/13] netlink: specs: rt-neigh: Extend the delneigh request attributes
Date: Fri, 4 Dec 2026 13:43:53 +0100
Message-ID: <9be57ad2a8d8218005d96948989fb34864020508.1796387296.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE941:EE_|CH3PR12MB9342:EE_
X-MS-Office365-Filtering-Correlation-Id: 27204af1-8f7a-423e-a3fe-08df5204777a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|1800799024|7416014|36860700016|23010399003|11063799006|261009223027099003|22082099003|18002099003|261021121427099003|10067099003|56012099006|261102123227099003|261021123027099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	bGGvbtSnIeSh0yxl6HZrq/r4yjye8hNVyScA1s/eJIqjZP+LXPSGrBtgklLpwRJGIqgAOlXI2iEOfbpmH1DFsF+kLeBFWjiGcF+AV1UczF9hb0fIC7khbFvOtuZ0dcnlXhnNnRCSn1HcqyFU3+xx9Ocjj3l7vTjje9xmDlUEpl7nmM09As0vXp8S02Bf+9AfvKnIooa/QS+u8d2DYe694YV6LNfjp3/vBylYwwU+u49gh8/bNa8gKY1saqMBF5e3yRixxbYh+aBbNdYvIOz5P/ynYTr1anxznu3wyf6IIDEgn5W7Prez36NVCw1wy89p1i6mXujmYc63zwDqHrdeZjL346Tuf8JhwCGiLa1i45Q8z86ZnomxavkHa8tAMXS39/JgSWsXAYxq22bEXtWjQz9HyWyqxsMjC7oFLdCK4/ve2uLY6k/lOuXnrkONF7IKlozfhmRNGWFgaaUf/1nLxUWfHkTNMHMNA2HInYcdvImYPtE9tvXC6iY4Yn1IcaTF+vHsbKuVeMUObwdkW4uT9YfyL5Ex/eSCk+Esx5CKX74fQATKsVKlJtEoQBnTYu0HBgCe8JsX3soRHGG5e4xO+IcTKV12yWFrjGHDrqksL7pPXsSR3fJi+Pd6/A7o4Q9pshEU/+ToeQbKwP/LQXFJM79FruwxqKuZ/o9Aciej0avQv0cK1Zqrs9GIfbJfBDmmZdCO8HVDCpN5tuigI50XjA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(1800799024)(7416014)(36860700016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KxA0knFHBGRBc0+Y6zBgofVLOftA/zUnAeajRacovYaE5OxuXsq2YhiahBUkXs9kaF64YFTMHWg5I3yU3XUMztlhQG4V338IoMGA/sorp5zgm5Ax+ocmnR56FPpGYCFDytCYnoxHE6BKi48YtewYTbzBQL9F0JtiLpEjuDh+sWkBMCMD0YN5GWfFJxGJvrIAqQ7YMyXuirpLC0IS6wPpE2XPFuSiZJFkVTqsdJBcVbBG1GBTyx34zQXjyTeh+fIvr/Q1zb8+LuWhZWPusylobvHqmQnjT4I95DunlEEnxdNIA8CJRHVNpx7I0a6uCk2/WOR2ZJ4FCc+8hG8takVWEKBiI3FW6C62UGlrRTiRuyNAJp+kMJ8WV80jmz1oARpo6oQIH5LpQUqofuOPAPAK62/gyfdJvO3ec59WOP1HVMDFiPTTPTTwTHNjwvqRb3TV
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:45:24.6365
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27204af1-8f7a-423e-a3fe-08df5204777a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE941.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9342

The kernel accepts more attributes in an RTM_DELNEIGH request than the
spec lists. FDB deletion identifies the entry by NDA_LLADDR and NDA_VLAN,
and bulk deletion (NLM_F_BULK) filters entries by NDA_NDM_STATE_MASK and
NDA_NDM_FLAGS_MASK.

Add lladdr, vlan, ndm-state-mask and ndm-flags-mask to the request
attributes of delneigh, so that these requests can be built through YNL.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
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

