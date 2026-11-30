Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043955;
	b=4tM8v1QZzhqgoupEaDrShBZlp01/tD6vwmmPpufR93lxogUyLvJ3JDTVpi4P5HWfo5Mu
	 nt5j8e+EGNCdOkR0FL8aNuR9RZvepRk99RLDxpYbHy2ST13HOZbWyOS8bMzn7OkcQD/Kv
	 v7ZRQejgbno3RzP+KAd9ahzApn1OP45mp4e8SIfYNIspByW2S6cFmJJu5tHA4XZCEKCBj
	 bqvHfk13WVTkYvVjO3fW2Xy0qBQ9yijKSKeWG26XkNMD5Vc/aNWBmAq3bqOXQwKY67V3B
	 aLU5h8W1NN6YDOADUMYgYJseOFqsSp7a4dFm1vPkaW8XUq/GycoLOc8byaFnBe8sJtA==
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
	bh=XFjWj7BNA6gaC70gp367FmMWHJOhG08ZC/kNQppsXRY=;
	b=s88ZNoRJPAnIPH1zIocNRMcUsSriwEI3kfvup0BRd6S8XY22kcJysfyWL0W0IHxUBAEO
	 BG9ZPzDNk+wIjtcW5MZV3A9z0h+pZyyThNVbDxOAc0Cwe7u+SbTOpQi0caoVWeIDHcMK6
	 G4L+EU9rIgOE39sJMD2O42QnxCe2wTl+yBe1quMLSOM61c80xdo3P11QdwSEYveC+iGi/
	 iam292NBXDaURgKjyFqRnBEWrBWo+41Hs9AlK+PSmg99yBSK6fNXy6dviBBSJTOoDiUps
	 xeNB0resdhkHj9fFX3cc/6HIYQXXk9/0p+j1AA3h4mSNWKRnYpyTAQMef3GCVHZHgfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JQrlLYiu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.12
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012012.outbound.protection.outlook.com [40.107.209.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5048606A320
	for <bridge@lists.linux.dev>; Mon, 30 Nov 2026 13:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5048606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JQrlLYiu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OaXPD6Eo7Zvtx63H11FQT7jEf4k5KGgx+7Fat/O4Al8NkrQtzBjbkJyA2WKwGgnSHYMArXekO2Q3RfIGrLuD1FPWCTqhRqezB0k5+DoJcnqZa/1gdf1zeoOn41VMB8qIad2tq7mwUB7W77XdIOFbs1KCap2C9eOU5qPJ16cV4xIYIvalfny/O2WmH22EJpb2PFV4/w3hHgPMIrcub+gNOjGxmMlem0Y2YH6/Dj17jAes8wVJUscyw/XGlGJqBS/5w7FzLskZew/YbxOcTqP62iqLmB1SYLf96L6Z70n4Er5Z9PZQcmIMoeSbG3jkTAkhHF0btpyxsHLcJXrrqHiZgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XFjWj7BNA6gaC70gp367FmMWHJOhG08ZC/kNQppsXRY=;
 b=ZpbOFv5TrD1DlQlq2f7mqs1UEN8o2z2RJVYX7pi0R6zP7fgTmAJ7x4nDRTtxz4sEHDShRGWTrfZFf/6Z4d4GV5Q1KFvTVjRAE+Gf/w8NV9KQxgI8BwW464zP/G6KZQjkNuqMKu8yMPD8PtLmzXUGIMeT80HguV4xQ1XwtAcr8q5jInmCETCWsLgmWgprmEBb576xXC/almLrTwHHICk869DthSokpXJcE/7XKqPTGCWhum3GnUZvwoDPzpBBfUKf6MqF83roe2APNMNJGnxc4299mh6KuQqtfZS0Jh8BHZ/c/gwqX7r9Ww3Si0ogbn/EjmQw0NKboGTCMrskiUKSVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=davemloft.net smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XFjWj7BNA6gaC70gp367FmMWHJOhG08ZC/kNQppsXRY=;
 b=JQrlLYiuSguMH7v9PkDSH+ZbrboD971/ZJftNzYFCWeYDmgiF0vc3x6GlmGYeQIR+5+4IJ/r8DxGAmH/0BPoY5Wz8/fulY1SMyx6LJUibTE72g3BzpLuqhWejfv8tCOfaxISU0got0Uxk2baClTZGeld34XQ53mqqrcny0p1yAf+eCqiFh33bxvqAK2NdxIs1Fl0x465jwV6JIJsV7w+w/+SzpnkIBwMCMz4tmNMz0Wp7MS5tvoEGNrzY9SH0s9luL5/xuGAY6HxHFBwcWKGLPMIXwB6Ow/AuBPMJRXCmxRMEFiZ54kty2AF/UZnOqLEj3asFaYn+7TFPYG9zq+tmw==
Received: from MW4PR04CA0367.namprd04.prod.outlook.com (2603:10b6:303:81::12)
 by SAVPR12MB999143.namprd12.prod.outlook.com (2603:10b6:806:4e5::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 13:05:51 +0000
Received: from CO1PEPF00018865.namprd03.prod.outlook.com
 (2603:10b6:303:81:cafe::2f) by MW4PR04CA0367.outlook.office365.com
 (2603:10b6:303:81::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:05:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CO1PEPF00018865.mail.protection.outlook.com (10.167.249.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:05:50 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 05:05:27 -0800
Received: from tuxedo.docsis.vodafone.cz (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:05:21 -0800
From: Petr Machata <petrm@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Nikolay Aleksandrov
	<razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>, Andy Roulin
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>, Shuah Khan <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>
Subject: [PATCH net-next v2 12/13] selftests: net: lib: py: Add RtnlNeighFamily
Date: Mon, 30 Nov 2026 14:03:28 +0100
Message-ID: <12fdb6e4dec83a0fe82218a37979892cda5788b1.1796041491.git.petrm@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018865:EE_|SAVPR12MB999143:EE_
X-MS-Office365-Filtering-Correlation-Id: e015e54d-ef73-49c2-9307-08df4ee2a87f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|82310400026|7416014|376014|36860700016|6133799003|18002099003|22082099003|3023799007|11063799006|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102130727099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	GBUvoGOn2QnyORdK+55z4HJB2rHfyzmJiLqu1LojOow6OaplwW4emjpZRPwELp+GHmlOp4l54uZQe5PQIsRj7m4+mzo0a5CKYccuqEHy2yg0NT5V13KYsVEr/LvSu7kJJSelzqJNtSmiRcT6KVKkOnyftgWvMr0C80gKBU0V0YOVsxeuxW7LN7x6hDH4K2L9IVi2ilbIQv0GthxOC69K5oldSpI6iF735jwRfmyyIIkn6XEHACalTax6BqUoBfM6jp27ssw8wUYfMIce63CztYk5UV1Q6/Ga8EJb+ckFvkYp7MVzmxscwSRo+CXSZuYMrrX1m73JNuQQyNecvqZDEjrb10uoXz6SsNtCJF/DgPt3s/CX2sfabeQmnyB3esWHfB7Szrhs2e8PJD6BRWoY8//Uel5zhlZwR6DE+rakrP5qa/BhJwePgZDyudmJlA7r1Ob8t1CESaOMeVR60HTB0mkD9R7HJKyzOs+zWzCRnxdCx+BOEWgIghwD9cMvridEFxnkX48vEgx+BTZ1EbMG53XPwdVwmFfxRulC+24AucMjQM92Myc6gQyJPb+yJzjkh01RTME/ddvGccjRpe9WpatGy8/YahJgtHFgIUcmedrTQdipEZU8qEW9XFNONoHfRwmz9JZS+LGiyG/zOlUrVtRbFZXtGA/7zmI/S2tC2UBefA6eMgMP3dA5pELyl92FwbVeOQKJOFRBroxDVEvWcA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(82310400026)(7416014)(376014)(36860700016)(6133799003)(18002099003)(22082099003)(3023799007)(11063799006)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102130727099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8zoI+0r88oPg02lbIrTel6m9yBpFEUjBoU+FLpof4NXt01pn4C/FdZqrq7q4y5cdjcWi1h3CVL9zd41iUVZqipFKmT2ACMLYSSpIDBa1AL3CGyjewU+zOQgEbEIsNcvMZCrOK1IEWDiOtxTBtyG4gkGTiS+lWvTJjHSzoPtavGoJV3F0H0+M2UmcalFtb/U34Yk4PFF4+kqNrb9g0+nfT5ATCumFgFSgp7ic2SAcY/DcpqmgaxnaeIrNxULMhwgZcqC/TqiUQ2vc8lGTMifTloyjuvigVZ/UoQrmqGYrSxdBeGpJxh41TNoN8M2+vo1D4xL4IcL9cFOMRg/RhfLA2X7konvQX0bMpegAze4oKDM+ao9khUGjsUqlHw1q8HhG8k2BrKbj/zVsuCJkXHyu0qdzd1wdvVxwTDMnJLpcEupXBFfGU/XkLD1ZOBIBjzjy
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:05:50.5390
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e015e54d-ef73-49c2-9307-08df4ee2a87f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018865.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999143

Add a YnlFamily wrapper for the rt-neigh spec, next to the ones for
rt-link, rt-addr and rt-route, and export it from lib.py.

Signed-off-by: Petr Machata <petrm@nvidia.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
---
CC: Shuah Khan <shuah@kernel.org>
CC: linux-kselftest@vger.kernel.org

 tools/testing/selftests/net/lib/py/__init__.py |  6 ++++--
 tools/testing/selftests/net/lib/py/ynl.py      | 10 +++++++++-
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/__init__.py b/tools/testing/selftests/net/lib/py/__init__.py
index b1696f432c7c..3f7696d06e6f 100644
--- a/tools/testing/selftests/net/lib/py/__init__.py
+++ b/tools/testing/selftests/net/lib/py/__init__.py
@@ -17,7 +17,8 @@ from .utils import CmdExitFailure, fd_read_timeout, cmd, bkg, defer, \
     ctl_file_write, wait_file, tool, tc
 from .bpf import bpf_map_set, bpf_map_dump, bpf_prog_map_ids
 from .ynl import NlError, NlctrlFamily, YnlFamily, \
-    EthtoolFamily, NetdevFamily, RtnlFamily, RtnlAddrFamily, RtnlRouteFamily
+    EthtoolFamily, NetdevFamily, RtnlFamily, RtnlNeighFamily, \
+    RtnlAddrFamily, RtnlRouteFamily
 from .ynl import NetshaperFamily, DevlinkFamily, GtpFamily, PSPFamily, Netlink
 
 __all__ = ["KSRC",
@@ -36,4 +37,5 @@ __all__ = ["KSRC",
            "NetshaperFamily", "DevlinkFamily", "GtpFamily", "PSPFamily",
            "NlError",
            "YnlFamily", "EthtoolFamily", "NetdevFamily", "RtnlFamily",
-           "NlctrlFamily", "RtnlAddrFamily", "RtnlRouteFamily", "Netlink"]
+           "RtnlNeighFamily", "NlctrlFamily", "RtnlAddrFamily",
+           "RtnlRouteFamily", "Netlink"]
diff --git a/tools/testing/selftests/net/lib/py/ynl.py b/tools/testing/selftests/net/lib/py/ynl.py
index 69a6e9d9b390..ac13bf1ff23d 100644
--- a/tools/testing/selftests/net/lib/py/ynl.py
+++ b/tools/testing/selftests/net/lib/py/ynl.py
@@ -29,7 +29,8 @@ except ModuleNotFoundError as e:
 
 __all__ = [
     "NlError", "NlPolicy", "Netlink", "YnlFamily", "SPEC_PATH",
-    "EthtoolFamily", "RtnlFamily", "RtnlAddrFamily", "RtnlRouteFamily",
+    "EthtoolFamily", "RtnlFamily", "RtnlNeighFamily", "RtnlAddrFamily",
+    "RtnlRouteFamily",
     "NetdevFamily", "NetshaperFamily", "NlctrlFamily", "DevlinkFamily",
     "GtpFamily", "PSPFamily",
 ]
@@ -49,6 +50,13 @@ class RtnlFamily(YnlFamily):
         super().__init__((SPEC_PATH / Path('rt-link.yaml')).as_posix(),
                          schema='', recv_size=recv_size)
 
+class RtnlNeighFamily(YnlFamily):
+    """Netlink interface for neighbour messages."""
+    # pylint: disable=too-few-public-methods
+    def __init__(self, recv_size=0):
+        super().__init__((SPEC_PATH / Path('rt-neigh.yaml')).as_posix(),
+                         schema='', recv_size=recv_size)
+
 class RtnlAddrFamily(YnlFamily):
     def __init__(self, recv_size=0):
         super().__init__((SPEC_PATH / Path('rt-addr.yaml')).as_posix(),
-- 
2.56.1

